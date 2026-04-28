import 'package:freezed_annotation/freezed_annotation.dart';

part 'study_log_model.freezed.dart';
part 'study_log_model.g.dart';

/// Study Log Model - Focus tracking with stickiness factor calculation
@freezed
class StudyLogModel with _$StudyLogModel {
  const factory StudyLogModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_id') required String habitId,
    @JsonKey(name: 'task_id') String? taskId, // Link to Task from Scheduler service
    
    // Time tracking
    @JsonKey(name: 'scheduled_start') required DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') required DateTime scheduledEnd,
    @JsonKey(name: 'actual_start') DateTime? actualStart,
    @JsonKey(name: 'actual_end') DateTime? actualEnd,
    
    // Deviation analysis (CRITICAL FOR AI)
    @JsonKey(name: 'deviation_duration') int? deviationDuration, // Minutes (Actual - Scheduled)
    @JsonKey(name: 'interruption_count') int? interruptionCount, // How many times distracted
    
    // Focus & productivity
    @JsonKey(name: 'flow_state_score') int? flowStateScore, // 1-5 (in the zone?)
    @JsonKey(name: 'productivity_rating') int? productivityRating, // 1-10 self-reported
    @JsonKey(name: 'energy_level_start') int? energyLevelStart, // 1-10
    @JsonKey(name: 'energy_level_end') int? energyLevelEnd, // 1-10
    
    // Context tags
    @JsonKey(name: 'context_tags') List<String>? contextTags, // Deep Work, Meeting, Admin
    @JsonKey(name: 'task_type') String? taskType, // coding, writing, reading, meeting
    
    // Environment
    String? location, // office, home, cafe
    @JsonKey(name: 'distraction_sources') List<String>? distractionSources, // phone, people, noise
    
    // Voice & sentiment
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    
    required bool completed,
    @JsonKey(name: 'abandoned_reason') String? abandonedReason,
    
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _StudyLogModel;

  factory StudyLogModel.fromJson(Map<String, dynamic> json) =>
      _$StudyLogModelFromJson(json);
}

/// DTO for creating a study log
@freezed
class CreateStudyLogDto with _$CreateStudyLogDto {
  const factory CreateStudyLogDto({
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'scheduled_start') required DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') required DateTime scheduledEnd,
    @JsonKey(name: 'actual_start') DateTime? actualStart,
    @JsonKey(name: 'actual_end') DateTime? actualEnd,
    @JsonKey(name: 'interruption_count') int? interruptionCount,
    @JsonKey(name: 'flow_state_score') int? flowStateScore,
    @JsonKey(name: 'productivity_rating') int? productivityRating,
    @JsonKey(name: 'energy_level_start') int? energyLevelStart,
    @JsonKey(name: 'energy_level_end') int? energyLevelEnd,
    @JsonKey(name: 'context_tags') List<String>? contextTags,
    @JsonKey(name: 'task_type') String? taskType,
    String? location,
    @JsonKey(name: 'distraction_sources') List<String>? distractionSources,
    @Default(true) bool completed,
    @JsonKey(name: 'abandoned_reason') String? abandonedReason,
  }) = _CreateStudyLogDto;

  factory CreateStudyLogDto.fromJson(Map<String, dynamic> json) =>
      _$CreateStudyLogDtoFromJson(json);
}
