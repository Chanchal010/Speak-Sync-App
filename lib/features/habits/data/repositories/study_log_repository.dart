import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/study_log_model.dart';

class StudyLogRepository {
  final DioClient _dioClient;

  StudyLogRepository(this._dioClient);

  /// Create a study log entry
  Future<StudyLogModel> createStudyLog(
    String habitId,
    CreateStudyLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/study-logs',
        data: dto.toJson(),
      );

      return StudyLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create study log: $e');
    }
  }

  /// Get study logs for a habit
  Future<List<StudyLogModel>> getStudyLogs(
    String habitId, {
    DateTime? startDate,
    DateTime? endDate,
    String? taskType,
    int skip = 0,
    int limit = 50,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'skip': skip,
        'limit': limit,
      };

      if (startDate != null) {
        queryParams['start_date'] = startDate.toIso8601String();
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate.toIso8601String();
      }
      if (taskType != null) {
        queryParams['task_type'] = taskType;
      }

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/study-logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => StudyLogModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch study logs: $e');
    }
  }

  /// Get a specific study log by ID
  Future<StudyLogModel> getStudyLogById(String habitId, String logId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/study-logs/$logId',
      );

      return StudyLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch study log: $e');
    }
  }

  /// Update a study log
  Future<StudyLogModel> updateStudyLog(
    String habitId,
    String logId,
    CreateStudyLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '/api/gateway/lifestyle/habits/$habitId/study-logs/$logId',
        data: dto.toJson(),
      );

      return StudyLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update study log: $e');
    }
  }

  /// Delete a study log
  Future<void> deleteStudyLog(String habitId, String logId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId/study-logs/$logId',
      );
    } catch (e) {
      throw Exception('Failed to delete study log: $e');
    }
  }

  /// Get study log statistics (stickiness factor, deviation analysis)
  Future<Map<String, dynamic>> getStudyLogStats(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/study-logs/stats',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch study log stats: $e');
    }
  }
}
