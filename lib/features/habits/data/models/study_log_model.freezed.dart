// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'study_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudyLogModel _$StudyLogModelFromJson(Map<String, dynamic> json) {
  return _StudyLogModel.fromJson(json);
}

/// @nodoc
mixin _$StudyLogModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_id')
  String get habitId => throw _privateConstructorUsedError;
  @JsonKey(name: 'task_id')
  String? get taskId => throw _privateConstructorUsedError; // Link to Task from Scheduler service
  // Time tracking
  @JsonKey(name: 'scheduled_start')
  DateTime get scheduledStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduled_end')
  DateTime get scheduledEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'actual_start')
  DateTime? get actualStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'actual_end')
  DateTime? get actualEnd => throw _privateConstructorUsedError; // Deviation analysis (CRITICAL FOR AI)
  @JsonKey(name: 'deviation_duration')
  int? get deviationDuration => throw _privateConstructorUsedError; // Minutes (Actual - Scheduled)
  @JsonKey(name: 'interruption_count')
  int? get interruptionCount => throw _privateConstructorUsedError; // How many times distracted
  // Focus & productivity
  @JsonKey(name: 'flow_state_score')
  int? get flowStateScore => throw _privateConstructorUsedError; // 1-5 (in the zone?)
  @JsonKey(name: 'productivity_rating')
  int? get productivityRating => throw _privateConstructorUsedError; // 1-10 self-reported
  @JsonKey(name: 'energy_level_start')
  int? get energyLevelStart => throw _privateConstructorUsedError; // 1-10
  @JsonKey(name: 'energy_level_end')
  int? get energyLevelEnd => throw _privateConstructorUsedError; // 1-10
  // Context tags
  @JsonKey(name: 'context_tags')
  List<String>? get contextTags => throw _privateConstructorUsedError; // Deep Work, Meeting, Admin
  @JsonKey(name: 'task_type')
  String? get taskType => throw _privateConstructorUsedError; // coding, writing, reading, meeting
  // Environment
  String? get location =>
      throw _privateConstructorUsedError; // office, home, cafe
  @JsonKey(name: 'distraction_sources')
  List<String>? get distractionSources => throw _privateConstructorUsedError; // phone, people, noise
  // Voice & sentiment
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript => throw _privateConstructorUsedError;
  @JsonKey(name: 'sentiment_score')
  double? get sentimentScore => throw _privateConstructorUsedError;
  bool get completed => throw _privateConstructorUsedError;
  @JsonKey(name: 'abandoned_reason')
  String? get abandonedReason => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this StudyLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudyLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudyLogModelCopyWith<StudyLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudyLogModelCopyWith<$Res> {
  factory $StudyLogModelCopyWith(
    StudyLogModel value,
    $Res Function(StudyLogModel) then,
  ) = _$StudyLogModelCopyWithImpl<$Res, StudyLogModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'scheduled_start') DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') DateTime scheduledEnd,
    @JsonKey(name: 'actual_start') DateTime? actualStart,
    @JsonKey(name: 'actual_end') DateTime? actualEnd,
    @JsonKey(name: 'deviation_duration') int? deviationDuration,
    @JsonKey(name: 'interruption_count') int? interruptionCount,
    @JsonKey(name: 'flow_state_score') int? flowStateScore,
    @JsonKey(name: 'productivity_rating') int? productivityRating,
    @JsonKey(name: 'energy_level_start') int? energyLevelStart,
    @JsonKey(name: 'energy_level_end') int? energyLevelEnd,
    @JsonKey(name: 'context_tags') List<String>? contextTags,
    @JsonKey(name: 'task_type') String? taskType,
    String? location,
    @JsonKey(name: 'distraction_sources') List<String>? distractionSources,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    bool completed,
    @JsonKey(name: 'abandoned_reason') String? abandonedReason,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$StudyLogModelCopyWithImpl<$Res, $Val extends StudyLogModel>
    implements $StudyLogModelCopyWith<$Res> {
  _$StudyLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudyLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? taskId = freezed,
    Object? scheduledStart = null,
    Object? scheduledEnd = null,
    Object? actualStart = freezed,
    Object? actualEnd = freezed,
    Object? deviationDuration = freezed,
    Object? interruptionCount = freezed,
    Object? flowStateScore = freezed,
    Object? productivityRating = freezed,
    Object? energyLevelStart = freezed,
    Object? energyLevelEnd = freezed,
    Object? contextTags = freezed,
    Object? taskType = freezed,
    Object? location = freezed,
    Object? distractionSources = freezed,
    Object? voiceTranscript = freezed,
    Object? sentimentScore = freezed,
    Object? completed = null,
    Object? abandonedReason = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            habitId: null == habitId
                ? _value.habitId
                : habitId // ignore: cast_nullable_to_non_nullable
                      as String,
            taskId: freezed == taskId
                ? _value.taskId
                : taskId // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduledStart: null == scheduledStart
                ? _value.scheduledStart
                : scheduledStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            scheduledEnd: null == scheduledEnd
                ? _value.scheduledEnd
                : scheduledEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            actualStart: freezed == actualStart
                ? _value.actualStart
                : actualStart // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            actualEnd: freezed == actualEnd
                ? _value.actualEnd
                : actualEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            deviationDuration: freezed == deviationDuration
                ? _value.deviationDuration
                : deviationDuration // ignore: cast_nullable_to_non_nullable
                      as int?,
            interruptionCount: freezed == interruptionCount
                ? _value.interruptionCount
                : interruptionCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            flowStateScore: freezed == flowStateScore
                ? _value.flowStateScore
                : flowStateScore // ignore: cast_nullable_to_non_nullable
                      as int?,
            productivityRating: freezed == productivityRating
                ? _value.productivityRating
                : productivityRating // ignore: cast_nullable_to_non_nullable
                      as int?,
            energyLevelStart: freezed == energyLevelStart
                ? _value.energyLevelStart
                : energyLevelStart // ignore: cast_nullable_to_non_nullable
                      as int?,
            energyLevelEnd: freezed == energyLevelEnd
                ? _value.energyLevelEnd
                : energyLevelEnd // ignore: cast_nullable_to_non_nullable
                      as int?,
            contextTags: freezed == contextTags
                ? _value.contextTags
                : contextTags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            taskType: freezed == taskType
                ? _value.taskType
                : taskType // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            distractionSources: freezed == distractionSources
                ? _value.distractionSources
                : distractionSources // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            voiceTranscript: freezed == voiceTranscript
                ? _value.voiceTranscript
                : voiceTranscript // ignore: cast_nullable_to_non_nullable
                      as String?,
            sentimentScore: freezed == sentimentScore
                ? _value.sentimentScore
                : sentimentScore // ignore: cast_nullable_to_non_nullable
                      as double?,
            completed: null == completed
                ? _value.completed
                : completed // ignore: cast_nullable_to_non_nullable
                      as bool,
            abandonedReason: freezed == abandonedReason
                ? _value.abandonedReason
                : abandonedReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudyLogModelImplCopyWith<$Res>
    implements $StudyLogModelCopyWith<$Res> {
  factory _$$StudyLogModelImplCopyWith(
    _$StudyLogModelImpl value,
    $Res Function(_$StudyLogModelImpl) then,
  ) = __$$StudyLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'scheduled_start') DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') DateTime scheduledEnd,
    @JsonKey(name: 'actual_start') DateTime? actualStart,
    @JsonKey(name: 'actual_end') DateTime? actualEnd,
    @JsonKey(name: 'deviation_duration') int? deviationDuration,
    @JsonKey(name: 'interruption_count') int? interruptionCount,
    @JsonKey(name: 'flow_state_score') int? flowStateScore,
    @JsonKey(name: 'productivity_rating') int? productivityRating,
    @JsonKey(name: 'energy_level_start') int? energyLevelStart,
    @JsonKey(name: 'energy_level_end') int? energyLevelEnd,
    @JsonKey(name: 'context_tags') List<String>? contextTags,
    @JsonKey(name: 'task_type') String? taskType,
    String? location,
    @JsonKey(name: 'distraction_sources') List<String>? distractionSources,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    bool completed,
    @JsonKey(name: 'abandoned_reason') String? abandonedReason,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$StudyLogModelImplCopyWithImpl<$Res>
    extends _$StudyLogModelCopyWithImpl<$Res, _$StudyLogModelImpl>
    implements _$$StudyLogModelImplCopyWith<$Res> {
  __$$StudyLogModelImplCopyWithImpl(
    _$StudyLogModelImpl _value,
    $Res Function(_$StudyLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudyLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? taskId = freezed,
    Object? scheduledStart = null,
    Object? scheduledEnd = null,
    Object? actualStart = freezed,
    Object? actualEnd = freezed,
    Object? deviationDuration = freezed,
    Object? interruptionCount = freezed,
    Object? flowStateScore = freezed,
    Object? productivityRating = freezed,
    Object? energyLevelStart = freezed,
    Object? energyLevelEnd = freezed,
    Object? contextTags = freezed,
    Object? taskType = freezed,
    Object? location = freezed,
    Object? distractionSources = freezed,
    Object? voiceTranscript = freezed,
    Object? sentimentScore = freezed,
    Object? completed = null,
    Object? abandonedReason = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$StudyLogModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        habitId: null == habitId
            ? _value.habitId
            : habitId // ignore: cast_nullable_to_non_nullable
                  as String,
        taskId: freezed == taskId
            ? _value.taskId
            : taskId // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduledStart: null == scheduledStart
            ? _value.scheduledStart
            : scheduledStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        scheduledEnd: null == scheduledEnd
            ? _value.scheduledEnd
            : scheduledEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        actualStart: freezed == actualStart
            ? _value.actualStart
            : actualStart // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        actualEnd: freezed == actualEnd
            ? _value.actualEnd
            : actualEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deviationDuration: freezed == deviationDuration
            ? _value.deviationDuration
            : deviationDuration // ignore: cast_nullable_to_non_nullable
                  as int?,
        interruptionCount: freezed == interruptionCount
            ? _value.interruptionCount
            : interruptionCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        flowStateScore: freezed == flowStateScore
            ? _value.flowStateScore
            : flowStateScore // ignore: cast_nullable_to_non_nullable
                  as int?,
        productivityRating: freezed == productivityRating
            ? _value.productivityRating
            : productivityRating // ignore: cast_nullable_to_non_nullable
                  as int?,
        energyLevelStart: freezed == energyLevelStart
            ? _value.energyLevelStart
            : energyLevelStart // ignore: cast_nullable_to_non_nullable
                  as int?,
        energyLevelEnd: freezed == energyLevelEnd
            ? _value.energyLevelEnd
            : energyLevelEnd // ignore: cast_nullable_to_non_nullable
                  as int?,
        contextTags: freezed == contextTags
            ? _value._contextTags
            : contextTags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        taskType: freezed == taskType
            ? _value.taskType
            : taskType // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        distractionSources: freezed == distractionSources
            ? _value._distractionSources
            : distractionSources // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        voiceTranscript: freezed == voiceTranscript
            ? _value.voiceTranscript
            : voiceTranscript // ignore: cast_nullable_to_non_nullable
                  as String?,
        sentimentScore: freezed == sentimentScore
            ? _value.sentimentScore
            : sentimentScore // ignore: cast_nullable_to_non_nullable
                  as double?,
        completed: null == completed
            ? _value.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
        abandonedReason: freezed == abandonedReason
            ? _value.abandonedReason
            : abandonedReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudyLogModelImpl implements _StudyLogModel {
  const _$StudyLogModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_id') required this.habitId,
    @JsonKey(name: 'task_id') this.taskId,
    @JsonKey(name: 'scheduled_start') required this.scheduledStart,
    @JsonKey(name: 'scheduled_end') required this.scheduledEnd,
    @JsonKey(name: 'actual_start') this.actualStart,
    @JsonKey(name: 'actual_end') this.actualEnd,
    @JsonKey(name: 'deviation_duration') this.deviationDuration,
    @JsonKey(name: 'interruption_count') this.interruptionCount,
    @JsonKey(name: 'flow_state_score') this.flowStateScore,
    @JsonKey(name: 'productivity_rating') this.productivityRating,
    @JsonKey(name: 'energy_level_start') this.energyLevelStart,
    @JsonKey(name: 'energy_level_end') this.energyLevelEnd,
    @JsonKey(name: 'context_tags') final List<String>? contextTags,
    @JsonKey(name: 'task_type') this.taskType,
    this.location,
    @JsonKey(name: 'distraction_sources')
    final List<String>? distractionSources,
    @JsonKey(name: 'voice_transcript') this.voiceTranscript,
    @JsonKey(name: 'sentiment_score') this.sentimentScore,
    required this.completed,
    @JsonKey(name: 'abandoned_reason') this.abandonedReason,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : _contextTags = contextTags,
       _distractionSources = distractionSources;

  factory _$StudyLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudyLogModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'habit_id')
  final String habitId;
  @override
  @JsonKey(name: 'task_id')
  final String? taskId;
  // Link to Task from Scheduler service
  // Time tracking
  @override
  @JsonKey(name: 'scheduled_start')
  final DateTime scheduledStart;
  @override
  @JsonKey(name: 'scheduled_end')
  final DateTime scheduledEnd;
  @override
  @JsonKey(name: 'actual_start')
  final DateTime? actualStart;
  @override
  @JsonKey(name: 'actual_end')
  final DateTime? actualEnd;
  // Deviation analysis (CRITICAL FOR AI)
  @override
  @JsonKey(name: 'deviation_duration')
  final int? deviationDuration;
  // Minutes (Actual - Scheduled)
  @override
  @JsonKey(name: 'interruption_count')
  final int? interruptionCount;
  // How many times distracted
  // Focus & productivity
  @override
  @JsonKey(name: 'flow_state_score')
  final int? flowStateScore;
  // 1-5 (in the zone?)
  @override
  @JsonKey(name: 'productivity_rating')
  final int? productivityRating;
  // 1-10 self-reported
  @override
  @JsonKey(name: 'energy_level_start')
  final int? energyLevelStart;
  // 1-10
  @override
  @JsonKey(name: 'energy_level_end')
  final int? energyLevelEnd;
  // 1-10
  // Context tags
  final List<String>? _contextTags;
  // 1-10
  // Context tags
  @override
  @JsonKey(name: 'context_tags')
  List<String>? get contextTags {
    final value = _contextTags;
    if (value == null) return null;
    if (_contextTags is EqualUnmodifiableListView) return _contextTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // Deep Work, Meeting, Admin
  @override
  @JsonKey(name: 'task_type')
  final String? taskType;
  // coding, writing, reading, meeting
  // Environment
  @override
  final String? location;
  // office, home, cafe
  final List<String>? _distractionSources;
  // office, home, cafe
  @override
  @JsonKey(name: 'distraction_sources')
  List<String>? get distractionSources {
    final value = _distractionSources;
    if (value == null) return null;
    if (_distractionSources is EqualUnmodifiableListView)
      return _distractionSources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // phone, people, noise
  // Voice & sentiment
  @override
  @JsonKey(name: 'voice_transcript')
  final String? voiceTranscript;
  @override
  @JsonKey(name: 'sentiment_score')
  final double? sentimentScore;
  @override
  final bool completed;
  @override
  @JsonKey(name: 'abandoned_reason')
  final String? abandonedReason;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'StudyLogModel(id: $id, userId: $userId, habitId: $habitId, taskId: $taskId, scheduledStart: $scheduledStart, scheduledEnd: $scheduledEnd, actualStart: $actualStart, actualEnd: $actualEnd, deviationDuration: $deviationDuration, interruptionCount: $interruptionCount, flowStateScore: $flowStateScore, productivityRating: $productivityRating, energyLevelStart: $energyLevelStart, energyLevelEnd: $energyLevelEnd, contextTags: $contextTags, taskType: $taskType, location: $location, distractionSources: $distractionSources, voiceTranscript: $voiceTranscript, sentimentScore: $sentimentScore, completed: $completed, abandonedReason: $abandonedReason, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudyLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.scheduledStart, scheduledStart) ||
                other.scheduledStart == scheduledStart) &&
            (identical(other.scheduledEnd, scheduledEnd) ||
                other.scheduledEnd == scheduledEnd) &&
            (identical(other.actualStart, actualStart) ||
                other.actualStart == actualStart) &&
            (identical(other.actualEnd, actualEnd) ||
                other.actualEnd == actualEnd) &&
            (identical(other.deviationDuration, deviationDuration) ||
                other.deviationDuration == deviationDuration) &&
            (identical(other.interruptionCount, interruptionCount) ||
                other.interruptionCount == interruptionCount) &&
            (identical(other.flowStateScore, flowStateScore) ||
                other.flowStateScore == flowStateScore) &&
            (identical(other.productivityRating, productivityRating) ||
                other.productivityRating == productivityRating) &&
            (identical(other.energyLevelStart, energyLevelStart) ||
                other.energyLevelStart == energyLevelStart) &&
            (identical(other.energyLevelEnd, energyLevelEnd) ||
                other.energyLevelEnd == energyLevelEnd) &&
            const DeepCollectionEquality().equals(
              other._contextTags,
              _contextTags,
            ) &&
            (identical(other.taskType, taskType) ||
                other.taskType == taskType) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(
              other._distractionSources,
              _distractionSources,
            ) &&
            (identical(other.voiceTranscript, voiceTranscript) ||
                other.voiceTranscript == voiceTranscript) &&
            (identical(other.sentimentScore, sentimentScore) ||
                other.sentimentScore == sentimentScore) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.abandonedReason, abandonedReason) ||
                other.abandonedReason == abandonedReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    userId,
    habitId,
    taskId,
    scheduledStart,
    scheduledEnd,
    actualStart,
    actualEnd,
    deviationDuration,
    interruptionCount,
    flowStateScore,
    productivityRating,
    energyLevelStart,
    energyLevelEnd,
    const DeepCollectionEquality().hash(_contextTags),
    taskType,
    location,
    const DeepCollectionEquality().hash(_distractionSources),
    voiceTranscript,
    sentimentScore,
    completed,
    abandonedReason,
    createdAt,
  ]);

  /// Create a copy of StudyLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudyLogModelImplCopyWith<_$StudyLogModelImpl> get copyWith =>
      __$$StudyLogModelImplCopyWithImpl<_$StudyLogModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudyLogModelImplToJson(this);
  }
}

abstract class _StudyLogModel implements StudyLogModel {
  const factory _StudyLogModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_id') required final String habitId,
    @JsonKey(name: 'task_id') final String? taskId,
    @JsonKey(name: 'scheduled_start') required final DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') required final DateTime scheduledEnd,
    @JsonKey(name: 'actual_start') final DateTime? actualStart,
    @JsonKey(name: 'actual_end') final DateTime? actualEnd,
    @JsonKey(name: 'deviation_duration') final int? deviationDuration,
    @JsonKey(name: 'interruption_count') final int? interruptionCount,
    @JsonKey(name: 'flow_state_score') final int? flowStateScore,
    @JsonKey(name: 'productivity_rating') final int? productivityRating,
    @JsonKey(name: 'energy_level_start') final int? energyLevelStart,
    @JsonKey(name: 'energy_level_end') final int? energyLevelEnd,
    @JsonKey(name: 'context_tags') final List<String>? contextTags,
    @JsonKey(name: 'task_type') final String? taskType,
    final String? location,
    @JsonKey(name: 'distraction_sources')
    final List<String>? distractionSources,
    @JsonKey(name: 'voice_transcript') final String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') final double? sentimentScore,
    required final bool completed,
    @JsonKey(name: 'abandoned_reason') final String? abandonedReason,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$StudyLogModelImpl;

  factory _StudyLogModel.fromJson(Map<String, dynamic> json) =
      _$StudyLogModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'habit_id')
  String get habitId;
  @override
  @JsonKey(name: 'task_id')
  String? get taskId; // Link to Task from Scheduler service
  // Time tracking
  @override
  @JsonKey(name: 'scheduled_start')
  DateTime get scheduledStart;
  @override
  @JsonKey(name: 'scheduled_end')
  DateTime get scheduledEnd;
  @override
  @JsonKey(name: 'actual_start')
  DateTime? get actualStart;
  @override
  @JsonKey(name: 'actual_end')
  DateTime? get actualEnd; // Deviation analysis (CRITICAL FOR AI)
  @override
  @JsonKey(name: 'deviation_duration')
  int? get deviationDuration; // Minutes (Actual - Scheduled)
  @override
  @JsonKey(name: 'interruption_count')
  int? get interruptionCount; // How many times distracted
  // Focus & productivity
  @override
  @JsonKey(name: 'flow_state_score')
  int? get flowStateScore; // 1-5 (in the zone?)
  @override
  @JsonKey(name: 'productivity_rating')
  int? get productivityRating; // 1-10 self-reported
  @override
  @JsonKey(name: 'energy_level_start')
  int? get energyLevelStart; // 1-10
  @override
  @JsonKey(name: 'energy_level_end')
  int? get energyLevelEnd; // 1-10
  // Context tags
  @override
  @JsonKey(name: 'context_tags')
  List<String>? get contextTags; // Deep Work, Meeting, Admin
  @override
  @JsonKey(name: 'task_type')
  String? get taskType; // coding, writing, reading, meeting
  // Environment
  @override
  String? get location; // office, home, cafe
  @override
  @JsonKey(name: 'distraction_sources')
  List<String>? get distractionSources; // phone, people, noise
  // Voice & sentiment
  @override
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript;
  @override
  @JsonKey(name: 'sentiment_score')
  double? get sentimentScore;
  @override
  bool get completed;
  @override
  @JsonKey(name: 'abandoned_reason')
  String? get abandonedReason;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of StudyLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudyLogModelImplCopyWith<_$StudyLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateStudyLogDto _$CreateStudyLogDtoFromJson(Map<String, dynamic> json) {
  return _CreateStudyLogDto.fromJson(json);
}

/// @nodoc
mixin _$CreateStudyLogDto {
  @JsonKey(name: 'task_id')
  String? get taskId => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduled_start')
  DateTime get scheduledStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduled_end')
  DateTime get scheduledEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'actual_start')
  DateTime? get actualStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'actual_end')
  DateTime? get actualEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'interruption_count')
  int? get interruptionCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'flow_state_score')
  int? get flowStateScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'productivity_rating')
  int? get productivityRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'energy_level_start')
  int? get energyLevelStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'energy_level_end')
  int? get energyLevelEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'context_tags')
  List<String>? get contextTags => throw _privateConstructorUsedError;
  @JsonKey(name: 'task_type')
  String? get taskType => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'distraction_sources')
  List<String>? get distractionSources => throw _privateConstructorUsedError;
  bool get completed => throw _privateConstructorUsedError;
  @JsonKey(name: 'abandoned_reason')
  String? get abandonedReason => throw _privateConstructorUsedError;

  /// Serializes this CreateStudyLogDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateStudyLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateStudyLogDtoCopyWith<CreateStudyLogDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateStudyLogDtoCopyWith<$Res> {
  factory $CreateStudyLogDtoCopyWith(
    CreateStudyLogDto value,
    $Res Function(CreateStudyLogDto) then,
  ) = _$CreateStudyLogDtoCopyWithImpl<$Res, CreateStudyLogDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'scheduled_start') DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') DateTime scheduledEnd,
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
    bool completed,
    @JsonKey(name: 'abandoned_reason') String? abandonedReason,
  });
}

/// @nodoc
class _$CreateStudyLogDtoCopyWithImpl<$Res, $Val extends CreateStudyLogDto>
    implements $CreateStudyLogDtoCopyWith<$Res> {
  _$CreateStudyLogDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateStudyLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskId = freezed,
    Object? scheduledStart = null,
    Object? scheduledEnd = null,
    Object? actualStart = freezed,
    Object? actualEnd = freezed,
    Object? interruptionCount = freezed,
    Object? flowStateScore = freezed,
    Object? productivityRating = freezed,
    Object? energyLevelStart = freezed,
    Object? energyLevelEnd = freezed,
    Object? contextTags = freezed,
    Object? taskType = freezed,
    Object? location = freezed,
    Object? distractionSources = freezed,
    Object? completed = null,
    Object? abandonedReason = freezed,
  }) {
    return _then(
      _value.copyWith(
            taskId: freezed == taskId
                ? _value.taskId
                : taskId // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduledStart: null == scheduledStart
                ? _value.scheduledStart
                : scheduledStart // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            scheduledEnd: null == scheduledEnd
                ? _value.scheduledEnd
                : scheduledEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            actualStart: freezed == actualStart
                ? _value.actualStart
                : actualStart // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            actualEnd: freezed == actualEnd
                ? _value.actualEnd
                : actualEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            interruptionCount: freezed == interruptionCount
                ? _value.interruptionCount
                : interruptionCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            flowStateScore: freezed == flowStateScore
                ? _value.flowStateScore
                : flowStateScore // ignore: cast_nullable_to_non_nullable
                      as int?,
            productivityRating: freezed == productivityRating
                ? _value.productivityRating
                : productivityRating // ignore: cast_nullable_to_non_nullable
                      as int?,
            energyLevelStart: freezed == energyLevelStart
                ? _value.energyLevelStart
                : energyLevelStart // ignore: cast_nullable_to_non_nullable
                      as int?,
            energyLevelEnd: freezed == energyLevelEnd
                ? _value.energyLevelEnd
                : energyLevelEnd // ignore: cast_nullable_to_non_nullable
                      as int?,
            contextTags: freezed == contextTags
                ? _value.contextTags
                : contextTags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            taskType: freezed == taskType
                ? _value.taskType
                : taskType // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            distractionSources: freezed == distractionSources
                ? _value.distractionSources
                : distractionSources // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            completed: null == completed
                ? _value.completed
                : completed // ignore: cast_nullable_to_non_nullable
                      as bool,
            abandonedReason: freezed == abandonedReason
                ? _value.abandonedReason
                : abandonedReason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateStudyLogDtoImplCopyWith<$Res>
    implements $CreateStudyLogDtoCopyWith<$Res> {
  factory _$$CreateStudyLogDtoImplCopyWith(
    _$CreateStudyLogDtoImpl value,
    $Res Function(_$CreateStudyLogDtoImpl) then,
  ) = __$$CreateStudyLogDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'scheduled_start') DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') DateTime scheduledEnd,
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
    bool completed,
    @JsonKey(name: 'abandoned_reason') String? abandonedReason,
  });
}

/// @nodoc
class __$$CreateStudyLogDtoImplCopyWithImpl<$Res>
    extends _$CreateStudyLogDtoCopyWithImpl<$Res, _$CreateStudyLogDtoImpl>
    implements _$$CreateStudyLogDtoImplCopyWith<$Res> {
  __$$CreateStudyLogDtoImplCopyWithImpl(
    _$CreateStudyLogDtoImpl _value,
    $Res Function(_$CreateStudyLogDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateStudyLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskId = freezed,
    Object? scheduledStart = null,
    Object? scheduledEnd = null,
    Object? actualStart = freezed,
    Object? actualEnd = freezed,
    Object? interruptionCount = freezed,
    Object? flowStateScore = freezed,
    Object? productivityRating = freezed,
    Object? energyLevelStart = freezed,
    Object? energyLevelEnd = freezed,
    Object? contextTags = freezed,
    Object? taskType = freezed,
    Object? location = freezed,
    Object? distractionSources = freezed,
    Object? completed = null,
    Object? abandonedReason = freezed,
  }) {
    return _then(
      _$CreateStudyLogDtoImpl(
        taskId: freezed == taskId
            ? _value.taskId
            : taskId // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduledStart: null == scheduledStart
            ? _value.scheduledStart
            : scheduledStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        scheduledEnd: null == scheduledEnd
            ? _value.scheduledEnd
            : scheduledEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        actualStart: freezed == actualStart
            ? _value.actualStart
            : actualStart // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        actualEnd: freezed == actualEnd
            ? _value.actualEnd
            : actualEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        interruptionCount: freezed == interruptionCount
            ? _value.interruptionCount
            : interruptionCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        flowStateScore: freezed == flowStateScore
            ? _value.flowStateScore
            : flowStateScore // ignore: cast_nullable_to_non_nullable
                  as int?,
        productivityRating: freezed == productivityRating
            ? _value.productivityRating
            : productivityRating // ignore: cast_nullable_to_non_nullable
                  as int?,
        energyLevelStart: freezed == energyLevelStart
            ? _value.energyLevelStart
            : energyLevelStart // ignore: cast_nullable_to_non_nullable
                  as int?,
        energyLevelEnd: freezed == energyLevelEnd
            ? _value.energyLevelEnd
            : energyLevelEnd // ignore: cast_nullable_to_non_nullable
                  as int?,
        contextTags: freezed == contextTags
            ? _value._contextTags
            : contextTags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        taskType: freezed == taskType
            ? _value.taskType
            : taskType // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        distractionSources: freezed == distractionSources
            ? _value._distractionSources
            : distractionSources // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        completed: null == completed
            ? _value.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
        abandonedReason: freezed == abandonedReason
            ? _value.abandonedReason
            : abandonedReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateStudyLogDtoImpl implements _CreateStudyLogDto {
  const _$CreateStudyLogDtoImpl({
    @JsonKey(name: 'task_id') this.taskId,
    @JsonKey(name: 'scheduled_start') required this.scheduledStart,
    @JsonKey(name: 'scheduled_end') required this.scheduledEnd,
    @JsonKey(name: 'actual_start') this.actualStart,
    @JsonKey(name: 'actual_end') this.actualEnd,
    @JsonKey(name: 'interruption_count') this.interruptionCount,
    @JsonKey(name: 'flow_state_score') this.flowStateScore,
    @JsonKey(name: 'productivity_rating') this.productivityRating,
    @JsonKey(name: 'energy_level_start') this.energyLevelStart,
    @JsonKey(name: 'energy_level_end') this.energyLevelEnd,
    @JsonKey(name: 'context_tags') final List<String>? contextTags,
    @JsonKey(name: 'task_type') this.taskType,
    this.location,
    @JsonKey(name: 'distraction_sources')
    final List<String>? distractionSources,
    this.completed = true,
    @JsonKey(name: 'abandoned_reason') this.abandonedReason,
  }) : _contextTags = contextTags,
       _distractionSources = distractionSources;

  factory _$CreateStudyLogDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateStudyLogDtoImplFromJson(json);

  @override
  @JsonKey(name: 'task_id')
  final String? taskId;
  @override
  @JsonKey(name: 'scheduled_start')
  final DateTime scheduledStart;
  @override
  @JsonKey(name: 'scheduled_end')
  final DateTime scheduledEnd;
  @override
  @JsonKey(name: 'actual_start')
  final DateTime? actualStart;
  @override
  @JsonKey(name: 'actual_end')
  final DateTime? actualEnd;
  @override
  @JsonKey(name: 'interruption_count')
  final int? interruptionCount;
  @override
  @JsonKey(name: 'flow_state_score')
  final int? flowStateScore;
  @override
  @JsonKey(name: 'productivity_rating')
  final int? productivityRating;
  @override
  @JsonKey(name: 'energy_level_start')
  final int? energyLevelStart;
  @override
  @JsonKey(name: 'energy_level_end')
  final int? energyLevelEnd;
  final List<String>? _contextTags;
  @override
  @JsonKey(name: 'context_tags')
  List<String>? get contextTags {
    final value = _contextTags;
    if (value == null) return null;
    if (_contextTags is EqualUnmodifiableListView) return _contextTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'task_type')
  final String? taskType;
  @override
  final String? location;
  final List<String>? _distractionSources;
  @override
  @JsonKey(name: 'distraction_sources')
  List<String>? get distractionSources {
    final value = _distractionSources;
    if (value == null) return null;
    if (_distractionSources is EqualUnmodifiableListView)
      return _distractionSources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final bool completed;
  @override
  @JsonKey(name: 'abandoned_reason')
  final String? abandonedReason;

  @override
  String toString() {
    return 'CreateStudyLogDto(taskId: $taskId, scheduledStart: $scheduledStart, scheduledEnd: $scheduledEnd, actualStart: $actualStart, actualEnd: $actualEnd, interruptionCount: $interruptionCount, flowStateScore: $flowStateScore, productivityRating: $productivityRating, energyLevelStart: $energyLevelStart, energyLevelEnd: $energyLevelEnd, contextTags: $contextTags, taskType: $taskType, location: $location, distractionSources: $distractionSources, completed: $completed, abandonedReason: $abandonedReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateStudyLogDtoImpl &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.scheduledStart, scheduledStart) ||
                other.scheduledStart == scheduledStart) &&
            (identical(other.scheduledEnd, scheduledEnd) ||
                other.scheduledEnd == scheduledEnd) &&
            (identical(other.actualStart, actualStart) ||
                other.actualStart == actualStart) &&
            (identical(other.actualEnd, actualEnd) ||
                other.actualEnd == actualEnd) &&
            (identical(other.interruptionCount, interruptionCount) ||
                other.interruptionCount == interruptionCount) &&
            (identical(other.flowStateScore, flowStateScore) ||
                other.flowStateScore == flowStateScore) &&
            (identical(other.productivityRating, productivityRating) ||
                other.productivityRating == productivityRating) &&
            (identical(other.energyLevelStart, energyLevelStart) ||
                other.energyLevelStart == energyLevelStart) &&
            (identical(other.energyLevelEnd, energyLevelEnd) ||
                other.energyLevelEnd == energyLevelEnd) &&
            const DeepCollectionEquality().equals(
              other._contextTags,
              _contextTags,
            ) &&
            (identical(other.taskType, taskType) ||
                other.taskType == taskType) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(
              other._distractionSources,
              _distractionSources,
            ) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.abandonedReason, abandonedReason) ||
                other.abandonedReason == abandonedReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    taskId,
    scheduledStart,
    scheduledEnd,
    actualStart,
    actualEnd,
    interruptionCount,
    flowStateScore,
    productivityRating,
    energyLevelStart,
    energyLevelEnd,
    const DeepCollectionEquality().hash(_contextTags),
    taskType,
    location,
    const DeepCollectionEquality().hash(_distractionSources),
    completed,
    abandonedReason,
  );

  /// Create a copy of CreateStudyLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateStudyLogDtoImplCopyWith<_$CreateStudyLogDtoImpl> get copyWith =>
      __$$CreateStudyLogDtoImplCopyWithImpl<_$CreateStudyLogDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateStudyLogDtoImplToJson(this);
  }
}

abstract class _CreateStudyLogDto implements CreateStudyLogDto {
  const factory _CreateStudyLogDto({
    @JsonKey(name: 'task_id') final String? taskId,
    @JsonKey(name: 'scheduled_start') required final DateTime scheduledStart,
    @JsonKey(name: 'scheduled_end') required final DateTime scheduledEnd,
    @JsonKey(name: 'actual_start') final DateTime? actualStart,
    @JsonKey(name: 'actual_end') final DateTime? actualEnd,
    @JsonKey(name: 'interruption_count') final int? interruptionCount,
    @JsonKey(name: 'flow_state_score') final int? flowStateScore,
    @JsonKey(name: 'productivity_rating') final int? productivityRating,
    @JsonKey(name: 'energy_level_start') final int? energyLevelStart,
    @JsonKey(name: 'energy_level_end') final int? energyLevelEnd,
    @JsonKey(name: 'context_tags') final List<String>? contextTags,
    @JsonKey(name: 'task_type') final String? taskType,
    final String? location,
    @JsonKey(name: 'distraction_sources')
    final List<String>? distractionSources,
    final bool completed,
    @JsonKey(name: 'abandoned_reason') final String? abandonedReason,
  }) = _$CreateStudyLogDtoImpl;

  factory _CreateStudyLogDto.fromJson(Map<String, dynamic> json) =
      _$CreateStudyLogDtoImpl.fromJson;

  @override
  @JsonKey(name: 'task_id')
  String? get taskId;
  @override
  @JsonKey(name: 'scheduled_start')
  DateTime get scheduledStart;
  @override
  @JsonKey(name: 'scheduled_end')
  DateTime get scheduledEnd;
  @override
  @JsonKey(name: 'actual_start')
  DateTime? get actualStart;
  @override
  @JsonKey(name: 'actual_end')
  DateTime? get actualEnd;
  @override
  @JsonKey(name: 'interruption_count')
  int? get interruptionCount;
  @override
  @JsonKey(name: 'flow_state_score')
  int? get flowStateScore;
  @override
  @JsonKey(name: 'productivity_rating')
  int? get productivityRating;
  @override
  @JsonKey(name: 'energy_level_start')
  int? get energyLevelStart;
  @override
  @JsonKey(name: 'energy_level_end')
  int? get energyLevelEnd;
  @override
  @JsonKey(name: 'context_tags')
  List<String>? get contextTags;
  @override
  @JsonKey(name: 'task_type')
  String? get taskType;
  @override
  String? get location;
  @override
  @JsonKey(name: 'distraction_sources')
  List<String>? get distractionSources;
  @override
  bool get completed;
  @override
  @JsonKey(name: 'abandoned_reason')
  String? get abandonedReason;

  /// Create a copy of CreateStudyLogDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateStudyLogDtoImplCopyWith<_$CreateStudyLogDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
