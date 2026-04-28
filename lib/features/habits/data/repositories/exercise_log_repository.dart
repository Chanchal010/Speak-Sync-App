import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/exercise_log_model.dart';

class ExerciseLogRepository {
  final DioClient _dioClient;

  ExerciseLogRepository(this._dioClient);

  /// Create an exercise log entry
  Future<ExerciseLogModel> createExerciseLog(
    String habitId,
    CreateExerciseLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/exercise-logs',
        data: dto.toJson(),
      );

      return ExerciseLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create exercise log: $e');
    }
  }

  /// Get exercise logs for a habit
  Future<List<ExerciseLogModel>> getExerciseLogs(
    String habitId, {
    DateTime? startDate,
    DateTime? endDate,
    String? activityType,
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
      if (activityType != null) {
        queryParams['activity_type'] = activityType;
      }

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/exercise-logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => ExerciseLogModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch exercise logs: $e');
    }
  }

  /// Get a specific exercise log by ID
  Future<ExerciseLogModel> getExerciseLogById(
      String habitId, String logId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/exercise-logs/$logId',
      );

      return ExerciseLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch exercise log: $e');
    }
  }

  /// Update an exercise log
  Future<ExerciseLogModel> updateExerciseLog(
    String habitId,
    String logId,
    CreateExerciseLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '/api/gateway/lifestyle/habits/$habitId/exercise-logs/$logId',
        data: dto.toJson(),
      );

      return ExerciseLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update exercise log: $e');
    }
  }

  /// Delete an exercise log
  Future<void> deleteExerciseLog(String habitId, String logId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId/exercise-logs/$logId',
      );
    } catch (e) {
      throw Exception('Failed to delete exercise log: $e');
    }
  }

  /// Get exercise log statistics
  Future<Map<String, dynamic>> getExerciseLogStats(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/exercise-logs/stats',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch exercise log stats: $e');
    }
  }
}
