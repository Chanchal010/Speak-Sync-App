import 'package:dio/dio.dart';
import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/calendar/data/models/event_model.dart';

class EventRepository {
  final DioClient _dioClient;

  EventRepository(this._dioClient);

  /// Get all events with optional filters
  Future<List<EventModel>> getEvents({
    DateTime? startDate,
    DateTime? endDate,
    String? eventType,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (startDate != null) {
        queryParams['startDate'] = startDate.toUtc().toIso8601String();
      }
      if (endDate != null) {
        queryParams['endDate'] = endDate.toUtc().toIso8601String();
      }
      if (eventType != null) {
        queryParams['eventType'] = eventType;
      }

      final response = await _dioClient.dio.get(
        '/api/scheduler/events',
        queryParameters: queryParams,
      );

      if (response.data['success'] == true) {
        final List<dynamic> eventsData = response.data['data'] ?? [];
        return eventsData
            .map((json) => EventModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      throw Exception('Failed to load events');
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Get events for a specific date
  Future<List<EventModel>> getEventsByDate(DateTime date) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      return await getEvents(
        startDate: startOfDay,
        endDate: endOfDay,
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Get a specific event by ID
  Future<EventModel> getEventById(String id) async {
    try {
      final response = await _dioClient.dio.get('/api/scheduler/events/$id');

      if (response.data['success'] == true) {
        return EventModel.fromJson(response.data['data']);
      }

      throw Exception('Event not found');
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Create a new event
  Future<EventModel> createEvent(CreateEventDto dto) async {
    try {
      final data = dto.toJson();
      
      // For all-day events, use midnight UTC to prevent timezone date shifting
      if (dto.isAllDay) {
        final startUtc = DateTime.utc(
          dto.startTime.year,
          dto.startTime.month,
          dto.startTime.day,
          0,
          0,
          0,
        );
        final endUtc = DateTime.utc(
          dto.endTime.year,
          dto.endTime.month,
          dto.endTime.day,
          23,
          59,
          59,
        );
        data['startTime'] = startUtc.toIso8601String();
        data['endTime'] = endUtc.toIso8601String();
      } else {
        // For timed events, convert local time to UTC
        data['startTime'] = dto.startTime.toUtc().toIso8601String();
        data['endTime'] = dto.endTime.toUtc().toIso8601String();
      }
      
      // Remove null values to avoid backend validation errors
      data.removeWhere((key, value) => value == null);

      final response = await _dioClient.dio.post(
        '/api/scheduler/events',
        data: data,
      );

      if (response.data['success'] == true) {
        return EventModel.fromJson(response.data['data']);
      }

      throw Exception('Failed to create event');
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Update an existing event
  Future<EventModel> updateEvent(String id, UpdateEventDto dto) async {
    try {
      final data = dto.toJson();
      // Remove null values
      data.removeWhere((key, value) => value == null);
      
      // Format dates to UTC ISO string
      if (dto.startTime != null && dto.endTime != null) {
        if (dto.isAllDay == true) {
          // For all-day events, use midnight UTC
          final startUtc = DateTime.utc(
            dto.startTime!.year,
            dto.startTime!.month,
            dto.startTime!.day,
            0,
            0,
            0,
          );
          final endUtc = DateTime.utc(
            dto.endTime!.year,
            dto.endTime!.month,
            dto.endTime!.day,
            23,
            59,
            59,
          );
          data['startTime'] = startUtc.toIso8601String();
          data['endTime'] = endUtc.toIso8601String();
        } else {
          // For timed events, convert to UTC
          data['startTime'] = dto.startTime!.toUtc().toIso8601String();
          data['endTime'] = dto.endTime!.toUtc().toIso8601String();
        }
      } else {
        if (dto.startTime != null) {
          data['startTime'] = dto.startTime!.toUtc().toIso8601String();
        }
        if (dto.endTime != null) {
          data['endTime'] = dto.endTime!.toUtc().toIso8601String();
        }
      }

      final response = await _dioClient.dio.put(
        '/api/scheduler/events/$id',
        data: data,
      );

      if (response.data['success'] == true) {
        return EventModel.fromJson(response.data['data']);
      }

      throw Exception('Failed to update event');
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Delete an event
  Future<void> deleteEvent(String id) async {
    try {
      final response = await _dioClient.dio.delete('/api/scheduler/events/$id');

      if (response.data['success'] != true) {
        throw Exception('Failed to delete event');
      }
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Get events grouped by date for a month
  Future<Map<DateTime, List<EventModel>>> getEventsForMonth(
    int year,
    int month,
  ) async {
    try {
      final startDate = DateTime(year, month, 1);
      final endDate = DateTime(year, month + 1, 0, 23, 59, 59);

      final events = await getEvents(
        startDate: startDate,
        endDate: endDate,
      );

      // Group events by date
      final Map<DateTime, List<EventModel>> eventsByDate = {};
      for (final event in events) {
        final eventDate = DateTime(
          event.startTime.year,
          event.startTime.month,
          event.startTime.day,
        );

        if (eventsByDate.containsKey(eventDate)) {
          eventsByDate[eventDate]!.add(event);
        } else {
          eventsByDate[eventDate] = [event];
        }
      }

      return eventsByDate;
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic error) {
    if (error is DioException) {
      if (error.response != null) {
        final data = error.response!.data;
        if (data is Map && data['message'] != null) {
          return data['message'];
        }
        return 'Server error: ${error.response!.statusCode}';
      }
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return 'Connection timeout. Please check your internet connection.';
      }
      return 'Network error. Please try again.';
    }
    return error.toString();
  }
}
