import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_log_model.freezed.dart';
part 'food_log_model.g.dart';

/// Food Log Model - Meal tracking with behavioral data
@freezed
class FoodLogModel with _$FoodLogModel {
  const factory FoodLogModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_id') required String habitId,
    
    // Core fields
    @JsonKey(name: 'meal_type') required String mealType, // breakfast, lunch, dinner, snack
    required DateTime timestamp,
    required String description,
    required String portion, // small, medium, large
    
    // AI Training fields
    @JsonKey(name: 'hunger_level') int? hungerLevel, // 1-10 before eating
    @JsonKey(name: 'satisfaction_level') int? satisfactionLevel, // 1-10 after eating
    @JsonKey(name: 'eating_speed') String? eatingSpeed, // slow, moderate, fast
    @JsonKey(name: 'emotional_state') String? emotionalState, // stressed, happy, neutral, sad
    String? location, // home, restaurant, work, car
    @JsonKey(name: 'social_context') String? socialContext, // alone, family, friends, business
    @JsonKey(name: 'distraction_level') int? distractionLevel, // 1-5 (phone/TV while eating)
    
    // Nutrition (optional)
    @JsonKey(name: 'estimated_calories') int? estimatedCalories,
    
    // Voice & context
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore, // -1.0 to 1.0
    
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _FoodLogModel;

  factory FoodLogModel.fromJson(Map<String, dynamic> json) =>
      _$FoodLogModelFromJson(json);
}

/// DTO for creating a food log
@freezed
class CreateFoodLogDto with _$CreateFoodLogDto {
  const factory CreateFoodLogDto({
    @JsonKey(name: 'meal_type') required String mealType,
    required String description,
    @Default('medium') String portion,
    @JsonKey(name: 'hunger_level') int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') String? eatingSpeed,
    @JsonKey(name: 'emotional_state') String? emotionalState,
    String? location,
    @JsonKey(name: 'social_context') String? socialContext,
    @JsonKey(name: 'distraction_level') int? distractionLevel,
    @JsonKey(name: 'estimated_calories') int? estimatedCalories,
  }) = _CreateFoodLogDto;

  factory CreateFoodLogDto.fromJson(Map<String, dynamic> json) =>
      _$CreateFoodLogDtoFromJson(json);
}
