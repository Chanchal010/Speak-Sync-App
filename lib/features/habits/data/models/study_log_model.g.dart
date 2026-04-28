// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'study_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudyLogModelImpl _$$StudyLogModelImplFromJson(Map<String, dynamic> json) =>
    _$StudyLogModelImpl(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      habitId: json['habit_id'] as String,
      taskId: json['task_id'] as String?,
      scheduledStart: DateTime.parse(json['scheduled_start'] as String),
      scheduledEnd: DateTime.parse(json['scheduled_end'] as String),
      actualStart: json['actual_start'] == null
          ? null
          : DateTime.parse(json['actual_start'] as String),
      actualEnd: json['actual_end'] == null
          ? null
          : DateTime.parse(json['actual_end'] as String),
      deviationDuration: (json['deviation_duration'] as num?)?.toInt(),
      interruptionCount: (json['interruption_count'] as num?)?.toInt(),
      flowStateScore: (json['flow_state_score'] as num?)?.toInt(),
      productivityRating: (json['productivity_rating'] as num?)?.toInt(),
      energyLevelStart: (json['energy_level_start'] as num?)?.toInt(),
      energyLevelEnd: (json['energy_level_end'] as num?)?.toInt(),
      contextTags: (json['context_tags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      taskType: json['task_type'] as String?,
      location: json['location'] as String?,
      distractionSources: (json['distraction_sources'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      voiceTranscript: json['voice_transcript'] as String?,
      sentimentScore: (json['sentiment_score'] as num?)?.toDouble(),
      completed: json['completed'] as bool,
      abandonedReason: json['abandoned_reason'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$StudyLogModelImplToJson(_$StudyLogModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'habit_id': instance.habitId,
      'task_id': instance.taskId,
      'scheduled_start': instance.scheduledStart.toIso8601String(),
      'scheduled_end': instance.scheduledEnd.toIso8601String(),
      'actual_start': instance.actualStart?.toIso8601String(),
      'actual_end': instance.actualEnd?.toIso8601String(),
      'deviation_duration': instance.deviationDuration,
      'interruption_count': instance.interruptionCount,
      'flow_state_score': instance.flowStateScore,
      'productivity_rating': instance.productivityRating,
      'energy_level_start': instance.energyLevelStart,
      'energy_level_end': instance.energyLevelEnd,
      'context_tags': instance.contextTags,
      'task_type': instance.taskType,
      'location': instance.location,
      'distraction_sources': instance.distractionSources,
      'voice_transcript': instance.voiceTranscript,
      'sentiment_score': instance.sentimentScore,
      'completed': instance.completed,
      'abandoned_reason': instance.abandonedReason,
      'created_at': instance.createdAt.toIso8601String(),
    };

_$CreateStudyLogDtoImpl _$$CreateStudyLogDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateStudyLogDtoImpl(
  taskId: json['task_id'] as String?,
  scheduledStart: DateTime.parse(json['scheduled_start'] as String),
  scheduledEnd: DateTime.parse(json['scheduled_end'] as String),
  actualStart: json['actual_start'] == null
      ? null
      : DateTime.parse(json['actual_start'] as String),
  actualEnd: json['actual_end'] == null
      ? null
      : DateTime.parse(json['actual_end'] as String),
  interruptionCount: (json['interruption_count'] as num?)?.toInt(),
  flowStateScore: (json['flow_state_score'] as num?)?.toInt(),
  productivityRating: (json['productivity_rating'] as num?)?.toInt(),
  energyLevelStart: (json['energy_level_start'] as num?)?.toInt(),
  energyLevelEnd: (json['energy_level_end'] as num?)?.toInt(),
  contextTags: (json['context_tags'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  taskType: json['task_type'] as String?,
  location: json['location'] as String?,
  distractionSources: (json['distraction_sources'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  completed: json['completed'] as bool? ?? true,
  abandonedReason: json['abandoned_reason'] as String?,
);

Map<String, dynamic> _$$CreateStudyLogDtoImplToJson(
  _$CreateStudyLogDtoImpl instance,
) => <String, dynamic>{
  'task_id': instance.taskId,
  'scheduled_start': instance.scheduledStart.toIso8601String(),
  'scheduled_end': instance.scheduledEnd.toIso8601String(),
  'actual_start': instance.actualStart?.toIso8601String(),
  'actual_end': instance.actualEnd?.toIso8601String(),
  'interruption_count': instance.interruptionCount,
  'flow_state_score': instance.flowStateScore,
  'productivity_rating': instance.productivityRating,
  'energy_level_start': instance.energyLevelStart,
  'energy_level_end': instance.energyLevelEnd,
  'context_tags': instance.contextTags,
  'task_type': instance.taskType,
  'location': instance.location,
  'distraction_sources': instance.distractionSources,
  'completed': instance.completed,
  'abandoned_reason': instance.abandonedReason,
};
