import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';

class HabitRepository {
  final DioClient _dioClient;

  HabitRepository(this._dioClient);

  /// Get all habits for the authenticated user
  Future<List<HabitModel>> getHabits({
    String? habitType,
    bool? isActive,
    int skip = 0,
    int limit = 100,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'skip': skip,
        'limit': limit,
      };
      
      if (habitType != null) queryParams['habit_type'] = habitType;
      if (isActive != null) queryParams['is_active'] = isActive;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => HabitModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch habits: $e');
    }
  }

  /// Get a specific habit by ID
  Future<HabitModel> getHabitById(String habitId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId',
      );

      return HabitModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch habit: $e');
    }
  }

  /// Create a new habit
  Future<HabitModel> createHabit(CreateHabitDto dto) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits',
        data: dto.toJson(),
      );

      return HabitModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create habit: $e');
    }
  }

  /// Update an existing habit
  Future<HabitModel> updateHabit(String habitId, UpdateHabitDto dto) async {
    try {
      final response = await _dioClient.dio.put(
        '/api/gateway/lifestyle/habits/$habitId',
        data: dto.toJson(),
      );

      return HabitModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update habit: $e');
    }
  }

  /// Delete a habit (soft delete)
  Future<void> deleteHabit(String habitId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId',
      );
    } catch (e) {
      throw Exception('Failed to delete habit: $e');
    }
  }

  /// Get habit statistics overview
  Future<HabitStatsModel> getHabitStats() async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/stats/overview',
      );

      if (response.data['success'] == true && response.data['data'] != null) {
        return HabitStatsModel.fromJson(response.data['data']);
      }

      throw Exception('Invalid stats response format');
    } catch (e) {
      throw Exception('Failed to fetch habit stats: $e');
    }
  }

  /// Log a habit completion
  Future<void> logHabit(String habitId, Map<String, dynamic> logData) async {
    try {
      await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/log',
        data: logData,
      );
    } catch (e) {
      throw Exception('Failed to log habit: $e');
    }
  }

  /// Get habit logs
  Future<List<dynamic>> getHabitLogs(
    String habitId, {
    String? startDate,
    String? endDate,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (startDate != null) queryParams['start_date'] = startDate;
      if (endDate != null) queryParams['end_date'] = endDate;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return response.data as List;
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch habit logs: $e');
    }
  }

  /// Get habit analytics
  Future<Map<String, dynamic>> getHabitAnalytics(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/analytics',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch habit analytics: $e');
    }
  }
}
