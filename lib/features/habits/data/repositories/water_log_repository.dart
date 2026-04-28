import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/water_log_model.dart';

class WaterLogRepository {
  final DioClient _dioClient;

  WaterLogRepository(this._dioClient);

  /// Create a water log entry
  Future<WaterLogModel> createWaterLog(
    String habitId,
    CreateWaterLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/water-logs',
        data: dto.toJson(),
      );

      return WaterLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create water log: $e');
    }
  }

  /// Get water logs for a habit
  Future<List<WaterLogModel>> getWaterLogs(
    String habitId, {
    DateTime? startDate,
    DateTime? endDate,
    int skip = 0,
    int limit = 100,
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
        '/api/gateway/lifestyle/habits/$habitId/water-logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => WaterLogModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch water logs: $e');
    }
  }

  /// Get a specific water log by ID
  Future<WaterLogModel> getWaterLogById(String habitId, String logId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/water-logs/$logId',
      );

      return WaterLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch water log: $e');
    }
  }

  /// Delete a water log
  Future<void> deleteWaterLog(String habitId, String logId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId/water-logs/$logId',
      );
    } catch (e) {
      throw Exception('Failed to delete water log: $e');
    }
  }

  /// Get water log statistics (daily intake, hydration patterns)
  Future<Map<String, dynamic>> getWaterLogStats(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/water-logs/stats',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch water log stats: $e');
    }
  }

  /// Get today's total water intake
  Future<int> getTodayIntake(String habitId) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      
      final logs = await getWaterLogs(
        habitId,
        startDate: startOfDay,
        endDate: now,
      );

      return logs.fold<int>(
        0,
        (sum, log) => sum + log.intakeVolume,
      );
    } catch (e) {
      throw Exception('Failed to calculate today intake: $e');
    }
  }
}
