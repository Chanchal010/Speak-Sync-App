// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SleepLogModelImpl _$$SleepLogModelImplFromJson(Map<String, dynamic> json) =>
    _$SleepLogModelImpl(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      habitId: json['habit_id'] as String,
      bedtime: DateTime.parse(json['bedtime'] as String),
      wakeTime: DateTime.parse(json['wake_time'] as String),
      sleepLatency: (json['sleep_latency'] as num?)?.toInt(),
      grogginessLevel: (json['grogginess_level'] as num?)?.toInt(),
      sleepDebt: (json['sleep_debt'] as num?)?.toDouble(),
      sleepQuality: (json['sleep_quality'] as num).toInt(),
      interruptions: (json['interruptions'] as num?)?.toInt(),
      dreamActivity: json['dream_activity'] as String?,
      preSleepActivity: json['pre_sleep_activity'] as String?,
      roomTemperature: (json['room_temperature'] as num?)?.toDouble(),
      screenTimeBefore: (json['screen_time_before'] as num?)?.toInt(),
      caffeineHoursBeforeBed: (json['caffeine_hours_before_bed'] as num?)
          ?.toDouble(),
      exerciseHoursBeforeBed: (json['exercise_hours_before_bed'] as num?)
          ?.toDouble(),
      totalSleepHours: (json['total_sleep_hours'] as num?)?.toDouble(),
      sleepEfficiency: (json['sleep_efficiency'] as num?)?.toDouble(),
      voiceTranscript: json['voice_transcript'] as String?,
      morningMood: json['morning_mood'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$SleepLogModelImplToJson(_$SleepLogModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'habit_id': instance.habitId,
      'bedtime': instance.bedtime.toIso8601String(),
      'wake_time': instance.wakeTime.toIso8601String(),
      'sleep_latency': instance.sleepLatency,
      'grogginess_level': instance.grogginessLevel,
      'sleep_debt': instance.sleepDebt,
      'sleep_quality': instance.sleepQuality,
      'interruptions': instance.interruptions,
      'dream_activity': instance.dreamActivity,
      'pre_sleep_activity': instance.preSleepActivity,
      'room_temperature': instance.roomTemperature,
      'screen_time_before': instance.screenTimeBefore,
      'caffeine_hours_before_bed': instance.caffeineHoursBeforeBed,
      'exercise_hours_before_bed': instance.exerciseHoursBeforeBed,
      'total_sleep_hours': instance.totalSleepHours,
      'sleep_efficiency': instance.sleepEfficiency,
      'voice_transcript': instance.voiceTranscript,
      'morning_mood': instance.morningMood,
      'created_at': instance.createdAt.toIso8601String(),
    };

_$CreateSleepLogDtoImpl _$$CreateSleepLogDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateSleepLogDtoImpl(
  bedtime: DateTime.parse(json['bedtime'] as String),
  wakeTime: DateTime.parse(json['wake_time'] as String),
  sleepQuality: (json['sleep_quality'] as num).toInt(),
  sleepLatency: (json['sleep_latency'] as num?)?.toInt(),
  grogginessLevel: (json['grogginess_level'] as num?)?.toInt(),
  interruptions: (json['interruptions'] as num?)?.toInt(),
  dreamActivity: json['dream_activity'] as String?,
  preSleepActivity: json['pre_sleep_activity'] as String?,
  roomTemperature: (json['room_temperature'] as num?)?.toDouble(),
  screenTimeBefore: (json['screen_time_before'] as num?)?.toInt(),
  caffeineHoursBeforeBed: (json['caffeine_hours_before_bed'] as num?)
      ?.toDouble(),
  exerciseHoursBeforeBed: (json['exercise_hours_before_bed'] as num?)
      ?.toDouble(),
  morningMood: json['morning_mood'] as String?,
);

Map<String, dynamic> _$$CreateSleepLogDtoImplToJson(
  _$CreateSleepLogDtoImpl instance,
) => <String, dynamic>{
  'bedtime': instance.bedtime.toIso8601String(),
  'wake_time': instance.wakeTime.toIso8601String(),
  'sleep_quality': instance.sleepQuality,
  'sleep_latency': instance.sleepLatency,
  'grogginess_level': instance.grogginessLevel,
  'interruptions': instance.interruptions,
  'dream_activity': instance.dreamActivity,
  'pre_sleep_activity': instance.preSleepActivity,
  'room_temperature': instance.roomTemperature,
  'screen_time_before': instance.screenTimeBefore,
  'caffeine_hours_before_bed': instance.caffeineHoursBeforeBed,
  'exercise_hours_before_bed': instance.exerciseHoursBeforeBed,
  'morning_mood': instance.morningMood,
};
