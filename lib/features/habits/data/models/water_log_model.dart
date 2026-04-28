import 'package:freezed_annotation/freezed_annotation.dart';

part 'water_log_model.freezed.dart';
part 'water_log_model.g.dart';

/// Water Log Model - Hydration tracking with cognitive correlation
@freezed
class WaterLogModel with _$WaterLogModel {
  const factory WaterLogModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_id') required String habitId,
    
    // Hydration data
    @JsonKey(name: 'intake_volume') required int intakeVolume, // ml - CRUCIAL
    required DateTime timestamp,
    
    // Dehydration indicators
    @JsonKey(name: 'urine_color') int? urineColor, // 1-8 (Armstrong Scale) - Gold Standard
    @JsonKey(name: 'thirst_intensity') int? thirstIntensity, // 1-5
    
    // Physiological tracking
    @JsonKey(name: 'caffeine_intake') int? caffeineIntake, // mg (diuretic - must subtract)
    @JsonKey(name: 'environment_temp') double? environmentTemp, // °C (affects requirement)
    @JsonKey(name: 'exercise_minutes') int? exerciseMinutes, // Increases need
    
    // Cognitive impact (CRUCIAL for AI)
    @JsonKey(name: 'cognitive_fog') bool? cognitiveFog, // Struggling to find words?
    @JsonKey(name: 'energy_level') int? energyLevel, // 1-10
    bool? headache,
    
    // Context
    @JsonKey(name: 'activity_level') String? activityLevel, // sedentary, active, intense
    String? location,
    
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _WaterLogModel;

  factory WaterLogModel.fromJson(Map<String, dynamic> json) =>
      _$WaterLogModelFromJson(json);
}

/// DTO for creating a water log
@freezed
class CreateWaterLogDto with _$CreateWaterLogDto {
  const factory CreateWaterLogDto({
    @JsonKey(name: 'intake_volume') required int intakeVolume,
    @JsonKey(name: 'urine_color') int? urineColor,
    @JsonKey(name: 'thirst_intensity') int? thirstIntensity,
    @JsonKey(name: 'caffeine_intake') int? caffeineIntake,
    @JsonKey(name: 'environment_temp') double? environmentTemp,
    @JsonKey(name: 'exercise_minutes') int? exerciseMinutes,
    @JsonKey(name: 'cognitive_fog') bool? cognitiveFog,
    @JsonKey(name: 'energy_level') int? energyLevel,
    bool? headache,
    @JsonKey(name: 'activity_level') String? activityLevel,
    String? location,
  }) = _CreateWaterLogDto;

  factory CreateWaterLogDto.fromJson(Map<String, dynamic> json) =>
      _$CreateWaterLogDtoFromJson(json);
}
