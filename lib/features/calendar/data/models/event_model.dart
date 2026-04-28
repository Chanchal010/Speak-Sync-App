import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
class EventModel with _$EventModel {
  const factory EventModel({
    required String id,
    required String userId,
    required String title,
    String? description,
    required DateTime startTime,
    required DateTime endTime,
    String? location,
    @Default('UTC') String timezone,
    @Default(false) bool isAllDay,
    String? colorHex,
    @Default([]) List<AttendeeModel> attendees,
    @Default([]) List<ReminderModel> reminders,
    String? eventType,
    int? estimatedDuration,
    String? recurrenceRule,
    DateTime? recurrenceEnd,
    @Default([]) List<String> exceptionDates,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}

@freezed
class AttendeeModel with _$AttendeeModel {
  const factory AttendeeModel({
    required String email,
    required String name,
    @Default('pending') String status,
  }) = _AttendeeModel;

  factory AttendeeModel.fromJson(Map<String, dynamic> json) =>
      _$AttendeeModelFromJson(json);
}

@freezed
class ReminderModel with _$ReminderModel {
  const factory ReminderModel({
    required int minutes,
    required String type,
  }) = _ReminderModel;

  factory ReminderModel.fromJson(Map<String, dynamic> json) =>
      _$ReminderModelFromJson(json);
}

@freezed
class CreateEventDto with _$CreateEventDto {
  const factory CreateEventDto({
    required String title,
    String? description,
    required DateTime startTime,
    required DateTime endTime,
    String? location,
    @Default('UTC') String timezone,
    @Default(false) bool isAllDay,
    String? colorHex,
    @Default([]) List<AttendeeModel> attendees,
    @Default([]) List<ReminderModel> reminders,
    String? eventType,
  }) = _CreateEventDto;

  factory CreateEventDto.fromJson(Map<String, dynamic> json) =>
      _$CreateEventDtoFromJson(json);
}

@freezed
class UpdateEventDto with _$UpdateEventDto {
  const factory UpdateEventDto({
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    String? location,
    String? timezone,
    bool? isAllDay,
    String? colorHex,
    List<AttendeeModel>? attendees,
    List<ReminderModel>? reminders,
    String? eventType,
  }) = _UpdateEventDto;

  factory UpdateEventDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateEventDtoFromJson(json);
}
