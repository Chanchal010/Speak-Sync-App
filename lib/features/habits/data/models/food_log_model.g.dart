// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FoodLogModelImpl _$$FoodLogModelImplFromJson(Map<String, dynamic> json) =>
    _$FoodLogModelImpl(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      habitId: json['habit_id'] as String,
      mealType: json['meal_type'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      description: json['description'] as String,
      portion: json['portion'] as String,
      hungerLevel: (json['hunger_level'] as num?)?.toInt(),
      satisfactionLevel: (json['satisfaction_level'] as num?)?.toInt(),
      eatingSpeed: json['eating_speed'] as String?,
      emotionalState: json['emotional_state'] as String?,
      location: json['location'] as String?,
      socialContext: json['social_context'] as String?,
      distractionLevel: (json['distraction_level'] as num?)?.toInt(),
      estimatedCalories: (json['estimated_calories'] as num?)?.toInt(),
      voiceTranscript: json['voice_transcript'] as String?,
      sentimentScore: (json['sentiment_score'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$FoodLogModelImplToJson(_$FoodLogModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'habit_id': instance.habitId,
      'meal_type': instance.mealType,
      'timestamp': instance.timestamp.toIso8601String(),
      'description': instance.description,
      'portion': instance.portion,
      'hunger_level': instance.hungerLevel,
      'satisfaction_level': instance.satisfactionLevel,
      'eating_speed': instance.eatingSpeed,
      'emotional_state': instance.emotionalState,
      'location': instance.location,
      'social_context': instance.socialContext,
      'distraction_level': instance.distractionLevel,
      'estimated_calories': instance.estimatedCalories,
      'voice_transcript': instance.voiceTranscript,
      'sentiment_score': instance.sentimentScore,
      'created_at': instance.createdAt.toIso8601String(),
    };

_$CreateFoodLogDtoImpl _$$CreateFoodLogDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateFoodLogDtoImpl(
  mealType: json['meal_type'] as String,
  description: json['description'] as String,
  portion: json['portion'] as String? ?? 'medium',
  hungerLevel: (json['hunger_level'] as num?)?.toInt(),
  satisfactionLevel: (json['satisfaction_level'] as num?)?.toInt(),
  eatingSpeed: json['eating_speed'] as String?,
  emotionalState: json['emotional_state'] as String?,
  location: json['location'] as String?,
  socialContext: json['social_context'] as String?,
  distractionLevel: (json['distraction_level'] as num?)?.toInt(),
  estimatedCalories: (json['estimated_calories'] as num?)?.toInt(),
);

Map<String, dynamic> _$$CreateFoodLogDtoImplToJson(
  _$CreateFoodLogDtoImpl instance,
) => <String, dynamic>{
  'meal_type': instance.mealType,
  'description': instance.description,
  'portion': instance.portion,
  'hunger_level': instance.hungerLevel,
  'satisfaction_level': instance.satisfactionLevel,
  'eating_speed': instance.eatingSpeed,
  'emotional_state': instance.emotionalState,
  'location': instance.location,
  'social_context': instance.socialContext,
  'distraction_level': instance.distractionLevel,
  'estimated_calories': instance.estimatedCalories,
};
