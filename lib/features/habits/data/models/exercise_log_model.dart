import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise_log_model.freezed.dart';
part 'exercise_log_model.g.dart';

/// Exercise Log Model - Workout tracking with RPE and recovery data
@freezed
class ExerciseLogModel with _$ExerciseLogModel {
  const factory ExerciseLogModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_id') required String habitId,
    
    // Core fields
    @JsonKey(name: 'activity_type') required String activityType, // Yoga, HIIT, Cardio, Lifting, Walking
    required int duration, // Minutes
    required DateTime timestamp,
    
    // Critical AI fields
    required int rpe, // Rate of Perceived Exertion (1-10) - CRUCIAL for AI
    @JsonKey(name: 'post_activity_energy') int? postActivityEnergy, // 1-5 (energized vs drained)
    @JsonKey(name: 'focus_areas') List<String>? focusAreas, // Legs, Mobility, Mindfulness
    
    // Recovery & context
    @JsonKey(name: 'sleep_quality_before') int? sleepQualityBefore, // 1-10
    @JsonKey(name: 'muscular_soreness') int? muscularSoreness, // 1-10
    @JsonKey(name: 'injury_risk') bool? injuryRisk,
    @JsonKey(name: 'weather_condition') String? weatherCondition, // hot, cold, ideal
    
    // Session details
    int? distance, // km
    @JsonKey(name: 'calories_burned') int? caloriesBurned,
    required bool completed,
    @JsonKey(name: 'skipped_reason') String? skippedReason,
    
    // Voice & sentiment
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'voice_sentiment') double? voiceSentiment, // -1.0 to 1.0
    
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ExerciseLogModel;

  factory ExerciseLogModel.fromJson(Map<String, dynamic> json) =>
      _$ExerciseLogModelFromJson(json);
}

/// DTO for creating an exercise log
@freezed
class CreateExerciseLogDto with _$CreateExerciseLogDto {
  const factory CreateExerciseLogDto({
    @JsonKey(name: 'activity_type') required String activityType,
    required int duration,
    required int rpe,
    @JsonKey(name: 'post_activity_energy') int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') int? muscularSoreness,
    @JsonKey(name: 'injury_risk') bool? injuryRisk,
    @JsonKey(name: 'weather_condition') String? weatherCondition,
    int? distance,
    @JsonKey(name: 'calories_burned') int? caloriesBurned,
    @Default(true) bool completed,
    @JsonKey(name: 'skipped_reason') String? skippedReason,
  }) = _CreateExerciseLogDto;

  factory CreateExerciseLogDto.fromJson(Map<String, dynamic> json) =>
      _$CreateExerciseLogDtoFromJson(json);
}
