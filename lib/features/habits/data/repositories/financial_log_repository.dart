import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/habits/data/models/financial_log_model.dart';

class FinancialLogRepository {
  final DioClient _dioClient;

  FinancialLogRepository(this._dioClient);

  /// Create a financial log entry
  Future<FinancialLogModel> createFinancialLog(
    String habitId,
    CreateFinancialLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/api/gateway/lifestyle/habits/$habitId/financial-logs',
        data: dto.toJson(),
      );

      return FinancialLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create financial log: $e');
    }
  }

  /// Get financial logs for a habit
  Future<List<FinancialLogModel>> getFinancialLogs(
    String habitId, {
    DateTime? startDate,
    DateTime? endDate,
    String? transactionType,
    String? category,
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
      if (transactionType != null) {
        queryParams['transaction_type'] = transactionType;
      }
      if (category != null) {
        queryParams['category'] = category;
      }

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/financial-logs',
        queryParameters: queryParams,
      );

      if (response.data is List) {
        return (response.data as List)
            .map((json) => FinancialLogModel.fromJson(json))
            .toList();
      }

      return [];
    } catch (e) {
      throw Exception('Failed to fetch financial logs: $e');
    }
  }

  /// Get a specific financial log by ID
  Future<FinancialLogModel> getFinancialLogById(
      String habitId, String logId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/financial-logs/$logId',
      );

      return FinancialLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch financial log: $e');
    }
  }

  /// Update a financial log
  Future<FinancialLogModel> updateFinancialLog(
    String habitId,
    String logId,
    CreateFinancialLogDto dto,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '/api/gateway/lifestyle/habits/$habitId/financial-logs/$logId',
        data: dto.toJson(),
      );

      return FinancialLogModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update financial log: $e');
    }
  }

  /// Delete a financial log
  Future<void> deleteFinancialLog(String habitId, String logId) async {
    try {
      await _dioClient.dio.delete(
        '/api/gateway/lifestyle/habits/$habitId/financial-logs/$logId',
      );
    } catch (e) {
      throw Exception('Failed to delete financial log: $e');
    }
  }

  /// Get financial log statistics
  Future<Map<String, dynamic>> getFinancialLogStats(
    String habitId, {
    int? days,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (days != null) queryParams['days'] = days;

      final response = await _dioClient.dio.get(
        '/api/gateway/lifestyle/habits/$habitId/financial-logs/stats',
        queryParameters: queryParams,
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to fetch financial log stats: $e');
    }
  }
}
