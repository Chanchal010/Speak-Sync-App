import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/sleep_log_model.dart';

class SleepLogRepository {
  final DioClient _dioClient;

  SleepLogRepository(this._dioClient);

  /// Create a sleep log entry
  Future<SleepLogModel> createSleepLog(
    String habitId,
    CreateSleepLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/sleep-logs',
        data: dto.toJson(),
      );

      return SleepLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create sleep log: $e');
    }
  }

  /// Get sleep logs for a habit
  Future<List<SleepLogModel>> getSleepLogs(
    String habitId, {
    DateTime? startDate,
    DateTime? endDate,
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

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/sleep-logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => SleepLogModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch sleep logs: $e');
    }
  }

  /// Get a specific sleep log by ID
  Future<SleepLogModel> getSleepLogById(String habitId, String logId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/sleep-logs/$logId',
      );

      return SleepLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch sleep log: $e');
    }
  }

  /// Update a sleep log
  Future<SleepLogModel> updateSleepLog(
    String habitId,
    String logId,
    CreateSleepLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '/api/gateway/lifestyle/habits/$habitId/sleep-logs/$logId',
        data: dto.toJson(),
      );

      return SleepLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update sleep log: $e');
    }
  }

  /// Delete a sleep log
  Future<void> deleteSleepLog(String habitId, String logId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId/sleep-logs/$logId',
      );
    } catch (e) {
      throw Exception('Failed to delete sleep log: $e');
    }
  }

  /// Get sleep log statistics (chronotype analysis, sleep debt, etc.)
  Future<Map<String, dynamic>> getSleepLogStats(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/sleep-logs/stats',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch sleep log stats: $e');
    }
  }
}
