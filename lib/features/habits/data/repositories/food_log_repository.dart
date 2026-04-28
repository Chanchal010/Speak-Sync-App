import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/food_log_model.dart';

class FoodLogRepository {
  final DioClient _dioClient;

  FoodLogRepository(this._dioClient);

  /// Create a food log entry
  Future<FoodLogModel> createFoodLog(
    String habitId,
    CreateFoodLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/food-logs',
        data: dto.toJson(),
      );

      return FoodLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create food log: $e');
    }
  }

  /// Get food logs for a habit
  Future<List<FoodLogModel>> getFoodLogs(
    String habitId, {
    DateTime? startDate,
    DateTime? endDate,
    String? mealType,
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
      if (mealType != null) {
        queryParams['meal_type'] = mealType;
      }

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/food-logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => FoodLogModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch food logs: $e');
    }
  }

  /// Get a specific food log by ID
  Future<FoodLogModel> getFoodLogById(String habitId, String logId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/food-logs/$logId',
      );

      return FoodLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch food log: $e');
    }
  }

  /// Update a food log
  Future<FoodLogModel> updateFoodLog(
    String habitId,
    String logId,
    CreateFoodLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '/api/gateway/lifestyle/habits/$habitId/food-logs/$logId',
        data: dto.toJson(),
      );

      return FoodLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update food log: $e');
    }
  }

  /// Delete a food log
  Future<void> deleteFoodLog(String habitId, String logId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId/food-logs/$logId',
      );
    } catch (e) {
      throw Exception('Failed to delete food log: $e');
    }
  }

  /// Get food log statistics
  Future<Map<String, dynamic>> getFoodLogStats(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/food-logs/stats',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch food log stats: $e');
    }
  }
}
