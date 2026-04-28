// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventModelImpl _$$EventModelImplFromJson(Map<String, dynamic> json) =>
    _$EventModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      location: json['location'] as String?,
      timezone: json['timezone'] as String? ?? 'UTC',
      isAllDay: json['isAllDay'] as bool? ?? false,
      colorHex: json['colorHex'] as String?,
      attendees:
          (json['attendees'] as List<dynamic>?)
              ?.map((e) => AttendeeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      reminders:
          (json['reminders'] as List<dynamic>?)
              ?.map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      eventType: json['eventType'] as String?,
      estimatedDuration: (json['estimatedDuration'] as num?)?.toInt(),
      recurrenceRule: json['recurrenceRule'] as String?,
      recurrenceEnd: json['recurrenceEnd'] == null
          ? null
          : DateTime.parse(json['recurrenceEnd'] as String),
      exceptionDates:
          (json['exceptionDates'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$EventModelImplToJson(_$EventModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'description': instance.description,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'location': instance.location,
      'timezone': instance.timezone,
      'isAllDay': instance.isAllDay,
      'colorHex': instance.colorHex,
      'attendees': instance.attendees,
      'reminders': instance.reminders,
      'eventType': instance.eventType,
      'estimatedDuration': instance.estimatedDuration,
      'recurrenceRule': instance.recurrenceRule,
      'recurrenceEnd': instance.recurrenceEnd?.toIso8601String(),
      'exceptionDates': instance.exceptionDates,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

_$AttendeeModelImpl _$$AttendeeModelImplFromJson(Map<String, dynamic> json) =>
    _$AttendeeModelImpl(
      email: json['email'] as String,
      name: json['name'] as String,
      status: json['status'] as String? ?? 'pending',
    );

Map<String, dynamic> _$$AttendeeModelImplToJson(_$AttendeeModelImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'status': instance.status,
    };

_$ReminderModelImpl _$$ReminderModelImplFromJson(Map<String, dynamic> json) =>
    _$ReminderModelImpl(
      minutes: (json['minutes'] as num).toInt(),
      type: json['type'] as String,
    );

Map<String, dynamic> _$$ReminderModelImplToJson(_$ReminderModelImpl instance) =>
    <String, dynamic>{'minutes': instance.minutes, 'type': instance.type};

_$CreateEventDtoImpl _$$CreateEventDtoImplFromJson(Map<String, dynamic> json) =>
    _$CreateEventDtoImpl(
      title: json['title'] as String,
      description: json['description'] as String?,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      location: json['location'] as String?,
      timezone: json['timezone'] as String? ?? 'UTC',
      isAllDay: json['isAllDay'] as bool? ?? false,
      colorHex: json['colorHex'] as String?,
      attendees:
          (json['attendees'] as List<dynamic>?)
              ?.map((e) => AttendeeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      reminders:
          (json['reminders'] as List<dynamic>?)
              ?.map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      eventType: json['eventType'] as String?,
    );

Map<String, dynamic> _$$CreateEventDtoImplToJson(
  _$CreateEventDtoImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'startTime': instance.startTime.toIso8601String(),
  'endTime': instance.endTime.toIso8601String(),
  'location': instance.location,
  'timezone': instance.timezone,
  'isAllDay': instance.isAllDay,
  'colorHex': instance.colorHex,
  'attendees': instance.attendees,
  'reminders': instance.reminders,
  'eventType': instance.eventType,
};

_$UpdateEventDtoImpl _$$UpdateEventDtoImplFromJson(Map<String, dynamic> json) =>
    _$UpdateEventDtoImpl(
      title: json['title'] as String?,
      description: json['description'] as String?,
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      location: json['location'] as String?,
      timezone: json['timezone'] as String?,
      isAllDay: json['isAllDay'] as bool?,
      colorHex: json['colorHex'] as String?,
      attendees: (json['attendees'] as List<dynamic>?)
          ?.map((e) => AttendeeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      reminders: (json['reminders'] as List<dynamic>?)
          ?.map((e) => ReminderModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      eventType: json['eventType'] as String?,
    );

Map<String, dynamic> _$$UpdateEventDtoImplToJson(
  _$UpdateEventDtoImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'startTime': instance.startTime?.toIso8601String(),
  'endTime': instance.endTime?.toIso8601String(),
  'location': instance.location,
  'timezone': instance.timezone,
  'isAllDay': instance.isAllDay,
  'colorHex': instance.colorHex,
  'attendees': instance.attendees,
  'reminders': instance.reminders,
  'eventType': instance.eventType,
};
