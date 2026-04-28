import 'package:freezed_annotation/freezed_annotation.dart';

part 'sleep_log_model.freezed.dart';
part 'sleep_log_model.g.dart';

/// Sleep Log Model - Sleep tracking with chronotype detection
@freezed
class SleepLogModel with _$SleepLogModel {
  const factory SleepLogModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_id') required String habitId,
    
    // Core sleep data
    required DateTime bedtime,
    @JsonKey(name: 'wake_time') required DateTime wakeTime,
    @JsonKey(name: 'sleep_latency') int? sleepLatency, // Minutes to fall asleep
    @JsonKey(name: 'grogginess_level') int? grogginessLevel, // 1-10 (difficulty waking up) - CRUCIAL
    @JsonKey(name: 'sleep_debt') double? sleepDebt, // Hours - rolling average of missed sleep
    
    // Sleep quality
    @JsonKey(name: 'sleep_quality') required int sleepQuality, // 1-10
    int? interruptions, // Wake-up count
    @JsonKey(name: 'dream_activity') String? dreamActivity, // vivid, none, nightmare
    
    // Context (CRUCIAL for AI)
    @JsonKey(name: 'pre_sleep_activity') String? preSleepActivity, // Coding, Reading, Phone
    @JsonKey(name: 'room_temperature') double? roomTemperature, // Celsius
    @JsonKey(name: 'screen_time_before') int? screenTimeBefore, // Minutes before bed
    @JsonKey(name: 'caffeine_hours_before_bed') double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') double? exerciseHoursBeforeBed,
    
    // Calculated fields
    @JsonKey(name: 'total_sleep_hours') double? totalSleepHours,
    @JsonKey(name: 'sleep_efficiency') double? sleepEfficiency, // Percentage
    
    // Voice & context
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'morning_mood') String? morningMood,
    
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SleepLogModel;

  factory SleepLogModel.fromJson(Map<String, dynamic> json) =>
      _$SleepLogModelFromJson(json);
}

/// DTO for creating a sleep log
@freezed
class CreateSleepLogDto with _$CreateSleepLogDto {
  const factory CreateSleepLogDto({
    required DateTime bedtime,
    @JsonKey(name: 'wake_time') required DateTime wakeTime,
    @JsonKey(name: 'sleep_quality') required int sleepQuality,
    @JsonKey(name: 'sleep_latency') int? sleepLatency,
    @JsonKey(name: 'grogginess_level') int? grogginessLevel,
    int? interruptions,
    @JsonKey(name: 'dream_activity') String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') String? preSleepActivity,
    @JsonKey(name: 'room_temperature') double? roomTemperature,
    @JsonKey(name: 'screen_time_before') int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') double? exerciseHoursBeforeBed,
    @JsonKey(name: 'morning_mood') String? morningMood,
  }) = _CreateSleepLogDto;

  factory CreateSleepLogDto.fromJson(Map<String, dynamic> json) =>
      _$CreateSleepLogDtoFromJson(json);
}
