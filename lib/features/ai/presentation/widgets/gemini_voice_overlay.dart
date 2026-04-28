import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/services/voice_service.dart';
import 'package:speak_sync_app/core/di/service_locator.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

/// Gemini-style full-screen voice interaction overlay.
/// Flow: Open → Auto-Greet → Auto-Listen → Process → Speak → Auto-Listen again
class GeminiVoiceOverlay extends StatefulWidget {
  const GeminiVoiceOverlay({super.key});

  static Future<void> show(BuildContext context) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const GeminiVoiceOverlay();
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
          ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.8, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
            ),
            child: child,
          ),
        );
      },
    );
  }

  @override
  State<GeminiVoiceOverlay> createState() => _GeminiVoiceOverlayState();
}

class _GeminiVoiceOverlayState extends State<GeminiVoiceOverlay>
    with TickerProviderStateMixin {
  late VoiceService _voiceService;
  late AnimationController _orbController;
  late AnimationController _pulseController;
  late AnimationController _rotationController;
  late AnimationController _waveController;

  VoiceState _currentState = VoiceState.idle;
  String _statusText = 'Starting...';
  String? _transcript;
  String? _aiResponse;
  String? _errorMessage;
  String? _actionConfirmation;
  Timer? _amplitudePoller;
  int _silentTicks = 0;
  static const int _silenceThresholdTicks = 7; // ~2.1s at 300ms poll
  static const double _silenceAmplitudeDb = -35.0;

  @override
  void initState() {
    super.initState();
    _voiceService = getIt<VoiceService>();

    // Main orb breathing animation
    _orbController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    // Pulse ring animation
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    // Rotation for gradient
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();

    // Wave animation for recording
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    // Auto-greet when overlay opens (like Gemini)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoGreetAndListen();
    });
  }

  @override
  void dispose() {
    _stopSilenceDetection();
    _orbController.dispose();
    _pulseController.dispose();
    _rotationController.dispose();
    _waveController.dispose();
    _voiceService.stopRecording();
    _voiceService.stopPlayback();
    super.dispose();
  }

  /// Auto-greet user when overlay opens, then start listening
  Future<void> _autoGreetAndListen() async {
    if (!mounted) return;

    // Step 1: Show greeting text
    setState(() {
      _currentState = VoiceState.speaking;
      _statusText = 'JARVIS is greeting you...';
      _aiResponse = 'Hey there! I\'m Jarvis, your Speak Sync AI assistant. How can I help you today?';
    });

    // Step 2: Synthesize and play greeting via TTS
    try {
      final greetText = 'Hey there! I\'m Jarvis, your Speak Sync AI assistant. How can I help you today?';
      
      // Call the synthesize endpoint to get audio
      final audioBytes = await _voiceService.synthesize(greetText, voice: 'nova');
      
      if (mounted) {
        await _voiceService.playAudio(audioBytes);
      }
    } catch (e) {
      print('Greeting TTS failed (continuing): $e');
    }

    // Step 3: After greeting, auto-start listening
    if (mounted) {
      await Future.delayed(const Duration(milliseconds: 500));
      await _startListening();
    }
  }

  Future<void> _handleTap() async {
    switch (_currentState) {
      case VoiceState.idle:
      case VoiceState.error:
        await _startListening();
        break;
      case VoiceState.recording:
        await _stopAndProcess();
        break;
      case VoiceState.processing:
        // Do nothing while processing
        break;
      case VoiceState.speaking:
        await _voiceService.stopPlayback();
        setState(() {
          _currentState = VoiceState.idle;
          _statusText = 'Tap to speak';
        });
        break;
    }
  }

  Future<void> _startListening() async {
    if (!mounted) return;

    setState(() {
      _currentState = VoiceState.recording;
      _statusText = 'Listening... (auto-stops on silence)';
      _errorMessage = null;
    });

    final success = await _voiceService.startRecording();
    if (!success && mounted) {
      setState(() {
        _currentState = VoiceState.error;
        _statusText = 'Microphone permission needed';
        _errorMessage = 'Please grant microphone access';
      });
    } else {
      // Start silence detection for auto-stop
      _startSilenceDetection();
    }
  }

  void _startSilenceDetection() {
    _silentTicks = 0;
    _amplitudePoller?.cancel();
    _amplitudePoller = Timer.periodic(const Duration(milliseconds: 300), (timer) async {
      if (_currentState != VoiceState.recording || !mounted) {
        timer.cancel();
        return;
      }
      try {
        // Use the VoiceService recorder's amplitude for real silence detection
        final dbLevel = await _voiceService.getAmplitude();
        if (dbLevel < _silenceAmplitudeDb) {
          _silentTicks++;
          if (_silentTicks >= _silenceThresholdTicks) {
            // ~2s of silence → auto-stop and process
            timer.cancel();
            if (mounted && _currentState == VoiceState.recording) {
              _stopAndProcess();
            }
          }
        } else {
          _silentTicks = 0; // Reset on voice activity
        }
      } catch (_) {}
    });
  }

  void _stopSilenceDetection() {
    _amplitudePoller?.cancel();
    _amplitudePoller = null;
    _silentTicks = 0;
  }

  Future<void> _stopAndProcess() async {
    if (!mounted) return;
    _stopSilenceDetection(); // Stop polling before processing

    try {
      setState(() {
        _currentState = VoiceState.processing;
        _statusText = 'Processing...';
        _actionConfirmation = null;
      });

      final result = await _voiceService.converse();

      if (!mounted) return;

      // Parse the Jarvis pipeline response.
      // VoiceService.converse() already played the audio — we only update UI here.
      final transcript = result['transcript'] as String?;
      final responseText = result['response_text'] as String?;

      // Extract action confirmation from the ActionExecutor result
      String? actionConfirm;
      final actionResult = result['action_result'];
      if (actionResult != null && actionResult is Map) {
        if (actionResult['action_executed'] == true) {
          actionConfirm = actionResult['confirmation_text'] as String?;
        }
      }

      setState(() {
        _transcript = transcript;
        _aiResponse = responseText ?? 'JARVIS is thinking...';
        _actionConfirmation = actionConfirm;
        _currentState = VoiceState.speaking;
        _statusText = responseText != null ? 'JARVIS responding...' : 'Processing...';
      });

      // VoiceService.converse() already played the audio synchronously above.
      // We just wait a beat for the state animation to settle, then auto-listen.

      if (mounted) {
        await Future.delayed(const Duration(milliseconds: 800));
        if (mounted && _currentState == VoiceState.speaking) {
          await _startListening();
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _currentState = VoiceState.error;
          _statusText = 'Something went wrong';
          _errorMessage = e.toString();
        });

        // Auto-retry listening after error
        await Future.delayed(const Duration(seconds: 2));
        if (mounted && _currentState == VoiceState.error) {
          await _startListening();
        }
      }
    }
  }

  void _close() {
    _voiceService.stopRecording();
    _voiceService.stopPlayback();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF060918),
              Color(0xFF0D1129),
              Color(0xFF141836),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              const Spacer(flex: 2),
              _buildOrb(),
              const SizedBox(height: 32),
              _buildStatusText(),
              const Spacer(flex: 1),
              _buildTranscriptArea(),
              const Spacer(flex: 1),
              _buildBottomControls(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _close,
            icon: const Icon(Icons.close, color: AppColors.textGray, size: 28),
          ),
          Text(
            'JARVIS',
            style: TextStyle(
              color: AppColors.textLight.withValues(alpha: 0.7),
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildOrb() {
    return GestureDetector(
      onTap: _handleTap,
      child: SizedBox(
        width: 220,
        height: 220,
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _orbController,
            _pulseController,
            _rotationController,
            _waveController,
          ]),
          builder: (context, child) {
            return CustomPaint(
              painter: _OrbPainter(
                state: _currentState,
                orbProgress: _orbController.value,
                pulseProgress: _pulseController.value,
                rotationProgress: _rotationController.value,
                waveProgress: _waveController.value,
              ),
              child: Center(
                child: _buildOrbIcon(),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildOrbIcon() {
    IconData icon;
    double size = 40;

    switch (_currentState) {
      case VoiceState.idle:
        icon = Icons.mic;
        break;
      case VoiceState.recording:
        icon = Icons.mic;
        size = 44;
        break;
      case VoiceState.processing:
        return SizedBox(
          width: 36,
          height: 36,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.white.withValues(alpha: 0.9),
            ),
          ),
        );
      case VoiceState.speaking:
        icon = Icons.volume_up;
        break;
      case VoiceState.error:
        icon = Icons.mic_off;
        break;
    }

    return Icon(icon, color: Colors.white.withValues(alpha: 0.95), size: size);
  }

  Widget _buildStatusText() {
    Color textColor;
    switch (_currentState) {
      case VoiceState.recording:
        textColor = const Color(0xFF4ECDC4);
        break;
      case VoiceState.processing:
        textColor = AppColors.primaryPurple;
        break;
      case VoiceState.speaking:
        textColor = const Color(0xFF4D9BF5);
        break;
      case VoiceState.error:
        textColor = AppColors.errorRed;
        break;
      default:
        textColor = AppColors.textLight;
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Text(
        _statusText,
        key: ValueKey(_statusText),
        style: TextStyle(
          color: textColor,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTranscriptArea() {
    if (_transcript == null &&
        _aiResponse == null &&
        _errorMessage == null &&
        _actionConfirmation == null) {
      return const SizedBox(height: 100);
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      constraints: const BoxConstraints(maxHeight: 250),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Action confirmation badge
            if (_actionConfirmation != null) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF4ECDC4).withValues(alpha: 0.2),
                      const Color(0xFF44B09E).withValues(alpha: 0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF4ECDC4).withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: Text(
                  _actionConfirmation!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF4ECDC4),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            if (_transcript != null) ...[
              const Text(
                'You said:',
                style: TextStyle(
                  color: AppColors.textGray,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _transcript!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
            if (_aiResponse != null) ...[
              const SizedBox(height: 16),
              Text(
                'JARVIS:',
                style: TextStyle(
                  color: AppColors.primaryPurple.withValues(alpha: 0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _aiResponse!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.errorRed.withValues(alpha: 0.8),
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Close button
        _buildControlButton(
          icon: Icons.close,
          label: 'Close',
          onTap: _close,
        ),
        const SizedBox(width: 60),
        // Action button
        if (_currentState == VoiceState.recording)
          _buildControlButton(
            icon: Icons.stop,
            label: 'Stop',
            onTap: _stopAndProcess,
            color: AppColors.errorRed,
          )
        else if (_currentState == VoiceState.idle ||
            _currentState == VoiceState.error)
          _buildControlButton(
            icon: Icons.mic,
            label: 'Speak',
            onTap: _startListening,
            color: AppColors.primaryPurple,
          ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (color ?? AppColors.textGray).withValues(alpha: 0.15),
              border: Border.all(
                color: (color ?? AppColors.textGray).withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: Icon(icon, color: color ?? AppColors.textGray, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: color ?? AppColors.textGray,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for the animated orb with Gemini-like aesthetics.
/// Draws concentric glowing rings with gradient colors that pulse,
/// rotate, and react to the current voice state.
class _OrbPainter extends CustomPainter {
  final VoiceState state;
  final double orbProgress;
  final double pulseProgress;
  final double rotationProgress;
  final double waveProgress;

  _OrbPainter({
    required this.state,
    required this.orbProgress,
    required this.pulseProgress,
    required this.rotationProgress,
    required this.waveProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = size.width * 0.28;

    // Draw outer pulse rings
    _drawPulseRings(canvas, center, baseRadius);

    // Draw main orb
    _drawMainOrb(canvas, center, baseRadius);

    // Draw glow particles
    _drawGlowParticles(canvas, center, baseRadius);
  }

  void _drawPulseRings(Canvas canvas, Offset center, double baseRadius) {
    final ringCount = state == VoiceState.recording ? 4 : 2;

    for (int i = 0; i < ringCount; i++) {
      final progress = (pulseProgress + i * (1.0 / ringCount)) % 1.0;
      final radius = baseRadius + (40 * progress);
      // FIX: Clamp opacity to valid range [0.0, 1.0]
      final opacity = ((1.0 - progress) *
              (state == VoiceState.recording ? 0.35 : 0.15))
          .clamp(0.0, 1.0);
      // FIX: Clamp strokeWidth to minimum 0.1 to avoid negative values
      final strokeWidth = (2.0 - (progress * 1.5)).clamp(0.1, 4.0);

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..shader = SweepGradient(
          center: Alignment.center,
          startAngle: rotationProgress * 2 * pi,
          colors: [
            Color.fromRGBO(107, 70, 245, opacity),
            Color.fromRGBO(233, 77, 136, opacity),
            Color.fromRGBO(78, 205, 196, opacity),
            Color.fromRGBO(107, 70, 245, opacity),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius));

      canvas.drawCircle(center, radius, paint);
    }
  }

  void _drawMainOrb(Canvas canvas, Offset center, double baseRadius) {
    // Breathing effect
    double breathScale;
    switch (state) {
      case VoiceState.recording:
        breathScale = 1.0 + (0.08 * waveProgress);
        break;
      case VoiceState.processing:
        breathScale = 0.9 + (0.1 * orbProgress);
        break;
      case VoiceState.speaking:
        breathScale = 1.0 + (0.05 * waveProgress);
        break;
      default:
        breathScale = 1.0 + (0.03 * orbProgress);
    }

    final radius = baseRadius * breathScale;

    // Outer glow
    final glowOpacity = 0.4.clamp(0.0, 1.0);
    final glowPaint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 25)
      ..shader = RadialGradient(
        colors: _getOrbColors(glowOpacity),
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.3));

    canvas.drawCircle(center, radius * 1.1, glowPaint);

    // Main gradient orb
    final orbPaint = Paint()
      ..shader = SweepGradient(
        center: Alignment.center,
        startAngle: rotationProgress * 2 * pi,
        colors: _getOrbColors(0.9),
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, orbPaint);

    // Inner lighter layer for depth
    final innerPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Color.fromRGBO(255, 255, 255, 0.15),
          Color.fromRGBO(255, 255, 255, 0.0),
        ],
        stops: const [0.0, 0.7],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 0.8));

    canvas.drawCircle(center, radius * 0.8, innerPaint);
  }

  void _drawGlowParticles(Canvas canvas, Offset center, double baseRadius) {
    if (state != VoiceState.recording && state != VoiceState.speaking) return;

    final random = Random(42);
    final particleCount = state == VoiceState.recording ? 12 : 6;

    for (int i = 0; i < particleCount; i++) {
      final angle =
          (2 * pi * i / particleCount) + (rotationProgress * 2 * pi);
      final distance =
          baseRadius * (1.3 + 0.3 * sin(waveProgress * pi + i));
      final particleCenter = Offset(
        center.dx + cos(angle) * distance,
        center.dy + sin(angle) * distance,
      );

      final size = 2.0 + random.nextDouble() * 3;
      // FIX: Clamp particle opacity to valid range
      final opacity =
          (0.3 + 0.4 * sin(waveProgress * pi + i * 0.5)).clamp(0.0, 1.0);

      final particleColor = _getParticleColor(i);
      final paint = Paint()
        ..color = particleColor.withValues(alpha: opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

      canvas.drawCircle(particleCenter, size, paint);
    }
  }

  List<Color> _getOrbColors(double opacity) {
    // FIX: Clamp all opacity values to valid range [0.0, 1.0]
    final o = opacity.clamp(0.0, 1.0);

    switch (state) {
      case VoiceState.recording:
        return [
          Color.fromRGBO(78, 205, 196, o),
          Color.fromRGBO(107, 70, 245, o),
          Color.fromRGBO(233, 77, 136, o),
          Color.fromRGBO(78, 205, 196, o),
        ];
      case VoiceState.processing:
        final o2 = (o * 0.6).clamp(0.0, 1.0);
        return [
          Color.fromRGBO(107, 70, 245, o2),
          Color.fromRGBO(233, 77, 136, o2),
          Color.fromRGBO(107, 70, 245, o2),
          Color.fromRGBO(233, 77, 136, o2),
        ];
      case VoiceState.speaking:
        return [
          Color.fromRGBO(107, 70, 245, o),
          Color.fromRGBO(77, 155, 245, o),
          Color.fromRGBO(78, 205, 196, o),
          Color.fromRGBO(107, 70, 245, o),
        ];
      case VoiceState.error:
        final o3 = (o * 0.7).clamp(0.0, 1.0);
        final o4 = (o * 0.5).clamp(0.0, 1.0);
        return [
          Color.fromRGBO(233, 77, 92, o3),
          Color.fromRGBO(233, 77, 136, o4),
          Color.fromRGBO(233, 77, 92, o3),
          Color.fromRGBO(233, 77, 136, o4),
        ];
      default:
        final o5 = (o * 0.7).clamp(0.0, 1.0);
        final o6 = (o * 0.5).clamp(0.0, 1.0);
        final o7 = (o * 0.4).clamp(0.0, 1.0);
        return [
          Color.fromRGBO(107, 70, 245, o5),
          Color.fromRGBO(233, 77, 136, o6),
          Color.fromRGBO(78, 205, 196, o7),
          Color.fromRGBO(107, 70, 245, o5),
        ];
    }
  }

  Color _getParticleColor(int index) {
    final colors = [
      const Color(0xFF6B46F5),
      const Color(0xFFE94D88),
      const Color(0xFF4ECDC4),
      const Color(0xFF4D9BF5),
      const Color(0xFFFFC947),
    ];
    return colors[index % colors.length];
  }

  @override
  bool shouldRepaint(covariant _OrbPainter oldDelegate) => true;
}
