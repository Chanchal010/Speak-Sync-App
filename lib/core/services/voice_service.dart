import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:dio/dio.dart';
import 'package:speak_sync_app/core/network/dio_client.dart';

enum VoiceState {
  idle,
  recording,
  processing,
  speaking,
  error,
}

class VoiceService {
  final DioClient _dioClient;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();
  
  String? _currentRecordingPath;
  VoiceState _state = VoiceState.idle;

  VoiceService(this._dioClient);

  VoiceState get state => _state;

  /// Check and request microphone permission
  Future<bool> checkPermission() async {
    final status = await Permission.microphone.status;
    
    if (status.isGranted) {
      return true;
    }
    
    if (status.isDenied) {
      final result = await Permission.microphone.request();
      return result.isGranted;
    }
    
    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }
    
    return false;
  }

  /// Start recording audio
  Future<bool> startRecording() async {
    try {
      // Check permission
      final hasPermission = await checkPermission();
      if (!hasPermission) {
        _state = VoiceState.error;
        throw Exception('Microphone permission denied');
      }

      // Get temporary directory
      final directory = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      _currentRecordingPath = '${directory.path}/recording_$timestamp.wav';

      // Start recording
      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: _currentRecordingPath!,
      );

      _state = VoiceState.recording;
      return true;
    } catch (e) {
      _state = VoiceState.error;
      print('Error starting recording: $e');
      return false;
    }
  }

  /// Stop recording audio
  Future<String?> stopRecording() async {
    try {
      final path = await _recorder.stop();
      _state = VoiceState.idle;
      return path ?? _currentRecordingPath;
    } catch (e) {
      _state = VoiceState.error;
      print('Error stopping recording: $e');
      return null;
    }
  }

  /// Check if currently recording
  Future<bool> isRecording() async {
    return await _recorder.isRecording();
  }

  /// Get current recording amplitude (for silence detection)
  Future<double> getAmplitude() async {
    try {
      final amp = await _recorder.getAmplitude();
      return amp.current; // dBFS, typically -160 (silent) to 0 (max)
    } catch (_) {
      return -160.0; // Return silent if error
    }
  }

  /// Transcribe audio file to text (STT)
  Future<Map<String, dynamic>> transcribe(String audioPath) async {
    try {
      _state = VoiceState.processing;

      final file = File(audioPath);
      if (!await file.exists()) {
        throw Exception('Audio file not found');
      }

      final formData = FormData.fromMap({
        'audio': await MultipartFile.fromFile(
          audioPath,
          filename: 'recording.wav',
        ),
        'language': 'auto',
      });

      final response = await _dioClient.dio.post(
        '/api/gateway/ai/transcribe',
        data: formData,
      );

      _state = VoiceState.idle;
      return response.data['data'];
    } catch (e) {
      _state = VoiceState.error;
      print('Error transcribing audio: $e');
      rethrow;
    }
  }

  /// Convert text to speech (TTS)
  Future<Uint8List> synthesize(String text, {String voice = 'nova'}) async {
    try {
      _state = VoiceState.processing;

      // Gateway expects JSON body with text, voice, speed fields
      final response = await _dioClient.dio.post(
        '/api/gateway/ai/synthesize',
        data: {
          'text': text,
          'voice': voice,
          'speed': 1.0,
        },
        options: Options(responseType: ResponseType.bytes),
      );

      _state = VoiceState.idle;
      return Uint8List.fromList(response.data);
    } catch (e) {
      _state = VoiceState.error;
      print('Error synthesizing speech: $e');
      rethrow;
    }
  }

  /// Play audio from bytes
  Future<void> playAudio(Uint8List audioBytes) async {
    try {
      _state = VoiceState.speaking;

      // Save to temporary file
      final directory = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final audioPath = '${directory.path}/speech_$timestamp.mp3';
      
      final file = File(audioPath);
      await file.writeAsBytes(audioBytes);

      // Play audio
      await _player.play(DeviceFileSource(audioPath));

      // Wait for playback to complete
      await _player.onPlayerComplete.first;

      _state = VoiceState.idle;

      // Clean up
      await file.delete();
    } catch (e) {
      _state = VoiceState.error;
      print('Error playing audio: $e');
      rethrow;
    }
  }

  /// Stop audio playback
  Future<void> stopPlayback() async {
    await _player.stop();
    _state = VoiceState.idle;
  }

  /// Complete conversation flow: Record → STT → NLU → Action → TTS → Play
  /// Returns full Jarvis pipeline result including action confirmations
  Future<Map<String, dynamic>> converse() async {
    try {
      // 1. Stop recording and get path
      final audioPath = await stopRecording();
      if (audioPath == null) {
        throw Exception('No recording found');
      }

      _state = VoiceState.processing;

      // 2. Send to converse endpoint (now routes through full Jarvis pipeline)
      final file = File(audioPath);
      final formData = FormData.fromMap({
        'audio': await MultipartFile.fromFile(
          audioPath,
          filename: 'recording.wav',
        ),
        'language': 'auto',
        'voice': 'nova',
      });

      final response = await _dioClient.dio.post(
        '/api/gateway/ai/conversation/voice',  // Full Jarvis pipeline: STT → NLU → ActionExecutor → LLM → TTS
        data: formData,
      );

      // 3. Parse the full Jarvis pipeline response.
      // The Python ConversationService returns a nested structure:
      //   { transcription: { text }, response: { text }, action_result, audio_data }
      // Note: audio comes back as raw bytes in audio_data (not base64)
      // but the gateway may base64-encode it — handle both.
      final data = response.data is Map ? response.data : response.data['data'];

      // Normalise: try the nested Python shape first, fall back to flat gateway shape
      final transcription = data['transcription'];
      final String? transcript =
          (transcription is Map ? transcription['text'] : data['transcript']) as String?;

      final responseMap = data['response'];
      final String? responseText =
          (responseMap is Map ? responseMap['text'] : data['response_text']) as String?;

      // Audio may arrive as raw bytes (List<int>) or base64 string
      final dynamic rawAudio = data['audio_data'] ?? data['audio_base64'];

      Uint8List? audioBytes;
      if (rawAudio is String && rawAudio.isNotEmpty) {
        audioBytes = base64Decode(rawAudio);
      } else if (rawAudio is List) {
        audioBytes = Uint8List.fromList(rawAudio.cast<int>());
      }

      if (audioBytes != null) {
        try {
          await playAudio(audioBytes);
        } catch (audioError) {
          print('Warning: Could not play audio response: $audioError');
          _state = VoiceState.idle;
        }
      } else {
        _state = VoiceState.idle;
      }

      // Clean up recording file
      if (await file.exists()) {
        await file.delete();
      }

      // Return a normalised result map that the overlay can reliably read
      return {
        'transcript': transcript,
        'response_text': responseText,
        'action_result': data['action_result'],
        'audio_base64': rawAudio is String ? rawAudio : null,
        // Pass through the full raw response too in case callers need it
        'raw': data,
      };
    } catch (e) {
      _state = VoiceState.error;
      print('Error in conversation: $e');
      rethrow;
    }
  }

  /// Record and transcribe in one go
  Future<String> recordAndTranscribe() async {
    try {
      // Recording should already be stopped before calling this
      if (_currentRecordingPath == null) {
        throw Exception('No recording path available');
      }

      final result = await transcribe(_currentRecordingPath!);
      
      // Clean up
      final file = File(_currentRecordingPath!);
      if (await file.exists()) {
        await file.delete();
      }

      return result['text'] ?? '';
    } catch (e) {
      _state = VoiceState.error;
      rethrow;
    }
  }

  /// Dispose resources
  Future<void> dispose() async {
    await _recorder.dispose();
    await _player.dispose();
  }
}
