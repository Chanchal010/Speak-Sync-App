// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'water_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WaterLogModelImpl _$$WaterLogModelImplFromJson(Map<String, dynamic> json) =>
    _$WaterLogModelImpl(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      habitId: json['habit_id'] as String,
      intakeVolume: (json['intake_volume'] as num).toInt(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      urineColor: (json['urine_color'] as num?)?.toInt(),
      thirstIntensity: (json['thirst_intensity'] as num?)?.toInt(),
      caffeineIntake: (json['caffeine_intake'] as num?)?.toInt(),
      environmentTemp: (json['environment_temp'] as num?)?.toDouble(),
      exerciseMinutes: (json['exercise_minutes'] as num?)?.toInt(),
      cognitiveFog: json['cognitive_fog'] as bool?,
      energyLevel: (json['energy_level'] as num?)?.toInt(),
      headache: json['headache'] as bool?,
      activityLevel: json['activity_level'] as String?,
      location: json['location'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$WaterLogModelImplToJson(_$WaterLogModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'habit_id': instance.habitId,
      'intake_volume': instance.intakeVolume,
      'timestamp': instance.timestamp.toIso8601String(),
      'urine_color': instance.urineColor,
      'thirst_intensity': instance.thirstIntensity,
      'caffeine_intake': instance.caffeineIntake,
      'environment_temp': instance.environmentTemp,
      'exercise_minutes': instance.exerciseMinutes,
      'cognitive_fog': instance.cognitiveFog,
      'energy_level': instance.energyLevel,
      'headache': instance.headache,
      'activity_level': instance.activityLevel,
      'location': instance.location,
      'created_at': instance.createdAt.toIso8601String(),
    };

_$CreateWaterLogDtoImpl _$$CreateWaterLogDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateWaterLogDtoImpl(
  intakeVolume: (json['intake_volume'] as num).toInt(),
  urineColor: (json['urine_color'] as num?)?.toInt(),
  thirstIntensity: (json['thirst_intensity'] as num?)?.toInt(),
  caffeineIntake: (json['caffeine_intake'] as num?)?.toInt(),
  environmentTemp: (json['environment_temp'] as num?)?.toDouble(),
  exerciseMinutes: (json['exercise_minutes'] as num?)?.toInt(),
  cognitiveFog: json['cognitive_fog'] as bool?,
  energyLevel: (json['energy_level'] as num?)?.toInt(),
  headache: json['headache'] as bool?,
  activityLevel: json['activity_level'] as String?,
  location: json['location'] as String?,
);

Map<String, dynamic> _$$CreateWaterLogDtoImplToJson(
  _$CreateWaterLogDtoImpl instance,
) => <String, dynamic>{
  'intake_volume': instance.intakeVolume,
  'urine_color': instance.urineColor,
  'thirst_intensity': instance.thirstIntensity,
  'caffeine_intake': instance.caffeineIntake,
  'environment_temp': instance.environmentTemp,
  'exercise_minutes': instance.exerciseMinutes,
  'cognitive_fog': instance.cognitiveFog,
  'energy_level': instance.energyLevel,
  'headache': instance.headache,
  'activity_level': instance.activityLevel,
  'location': instance.location,
};
