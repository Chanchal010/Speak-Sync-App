// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExerciseLogModelImpl _$$ExerciseLogModelImplFromJson(
  Map<String, dynamic> json,
) => _$ExerciseLogModelImpl(
  id: json['_id'] as String,
  userId: json['user_id'] as String,
  habitId: json['habit_id'] as String,
  activityType: json['activity_type'] as String,
  duration: (json['duration'] as num).toInt(),
  timestamp: DateTime.parse(json['timestamp'] as String),
  rpe: (json['rpe'] as num).toInt(),
  postActivityEnergy: (json['post_activity_energy'] as num?)?.toInt(),
  focusAreas: (json['focus_areas'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  sleepQualityBefore: (json['sleep_quality_before'] as num?)?.toInt(),
  muscularSoreness: (json['muscular_soreness'] as num?)?.toInt(),
  injuryRisk: json['injury_risk'] as bool?,
  weatherCondition: json['weather_condition'] as String?,
  distance: (json['distance'] as num?)?.toInt(),
  caloriesBurned: (json['calories_burned'] as num?)?.toInt(),
  completed: json['completed'] as bool,
  skippedReason: json['skipped_reason'] as String?,
  voiceTranscript: json['voice_transcript'] as String?,
  voiceSentiment: (json['voice_sentiment'] as num?)?.toDouble(),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$ExerciseLogModelImplToJson(
  _$ExerciseLogModelImpl instance,
) => <String, dynamic>{
  '_id': instance.id,
  'user_id': instance.userId,
  'habit_id': instance.habitId,
  'activity_type': instance.activityType,
  'duration': instance.duration,
  'timestamp': instance.timestamp.toIso8601String(),
  'rpe': instance.rpe,
  'post_activity_energy': instance.postActivityEnergy,
  'focus_areas': instance.focusAreas,
  'sleep_quality_before': instance.sleepQualityBefore,
  'muscular_soreness': instance.muscularSoreness,
  'injury_risk': instance.injuryRisk,
  'weather_condition': instance.weatherCondition,
  'distance': instance.distance,
  'calories_burned': instance.caloriesBurned,
  'completed': instance.completed,
  'skipped_reason': instance.skippedReason,
  'voice_transcript': instance.voiceTranscript,
  'voice_sentiment': instance.voiceSentiment,
  'created_at': instance.createdAt.toIso8601String(),
};

_$CreateExerciseLogDtoImpl _$$CreateExerciseLogDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateExerciseLogDtoImpl(
  activityType: json['activity_type'] as String,
  duration: (json['duration'] as num).toInt(),
  rpe: (json['rpe'] as num).toInt(),
  postActivityEnergy: (json['post_activity_energy'] as num?)?.toInt(),
  focusAreas: (json['focus_areas'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  sleepQualityBefore: (json['sleep_quality_before'] as num?)?.toInt(),
  muscularSoreness: (json['muscular_soreness'] as num?)?.toInt(),
  injuryRisk: json['injury_risk'] as bool?,
  weatherCondition: json['weather_condition'] as String?,
  distance: (json['distance'] as num?)?.toInt(),
  caloriesBurned: (json['calories_burned'] as num?)?.toInt(),
  completed: json['completed'] as bool? ?? true,
  skippedReason: json['skipped_reason'] as String?,
);

Map<String, dynamic> _$$CreateExerciseLogDtoImplToJson(
  _$CreateExerciseLogDtoImpl instance,
) => <String, dynamic>{
  'activity_type': instance.activityType,
  'duration': instance.duration,
  'rpe': instance.rpe,
  'post_activity_energy': instance.postActivityEnergy,
  'focus_areas': instance.focusAreas,
  'sleep_quality_before': instance.sleepQualityBefore,
  'muscular_soreness': instance.muscularSoreness,
  'injury_risk': instance.injuryRisk,
  'weather_condition': instance.weatherCondition,
  'distance': instance.distance,
  'calories_burned': instance.caloriesBurned,
  'completed': instance.completed,
  'skipped_reason': instance.skippedReason,
};
