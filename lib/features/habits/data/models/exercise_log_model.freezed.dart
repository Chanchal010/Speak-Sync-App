// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ExerciseLogModel _$ExerciseLogModelFromJson(Map<String, dynamic> json) {
  return _ExerciseLogModel.fromJson(json);
}

/// @nodoc
mixin _$ExerciseLogModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_id')
  String get habitId => throw _privateConstructorUsedError; // Core fields
  @JsonKey(name: 'activity_type')
  String get activityType => throw _privateConstructorUsedError; // Yoga, HIIT, Cardio, Lifting, Walking
  int get duration => throw _privateConstructorUsedError; // Minutes
  DateTime get timestamp =>
      throw _privateConstructorUsedError; // Critical AI fields
  int get rpe =>
      throw _privateConstructorUsedError; // Rate of Perceived Exertion (1-10) - CRUCIAL for AI
  @JsonKey(name: 'post_activity_energy')
  int? get postActivityEnergy => throw _privateConstructorUsedError; // 1-5 (energized vs drained)
  @JsonKey(name: 'focus_areas')
  List<String>? get focusAreas => throw _privateConstructorUsedError; // Legs, Mobility, Mindfulness
  // Recovery & context
  @JsonKey(name: 'sleep_quality_before')
  int? get sleepQualityBefore => throw _privateConstructorUsedError; // 1-10
  @JsonKey(name: 'muscular_soreness')
  int? get muscularSoreness => throw _privateConstructorUsedError; // 1-10
  @JsonKey(name: 'injury_risk')
  bool? get injuryRisk => throw _privateConstructorUsedError;
  @JsonKey(name: 'weather_condition')
  String? get weatherCondition => throw _privateConstructorUsedError; // hot, cold, ideal
  // Session details
  int? get distance => throw _privateConstructorUsedError; // km
  @JsonKey(name: 'calories_burned')
  int? get caloriesBurned => throw _privateConstructorUsedError;
  bool get completed => throw _privateConstructorUsedError;
  @JsonKey(name: 'skipped_reason')
  String? get skippedReason => throw _privateConstructorUsedError; // Voice & sentiment
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript => throw _privateConstructorUsedError;
  @JsonKey(name: 'voice_sentiment')
  double? get voiceSentiment => throw _privateConstructorUsedError; // -1.0 to 1.0
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ExerciseLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseLogModelCopyWith<ExerciseLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseLogModelCopyWith<$Res> {
  factory $ExerciseLogModelCopyWith(
    ExerciseLogModel value,
    $Res Function(ExerciseLogModel) then,
  ) = _$ExerciseLogModelCopyWithImpl<$Res, ExerciseLogModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'activity_type') String activityType,
    int duration,
    DateTime timestamp,
    int rpe,
    @JsonKey(name: 'post_activity_energy') int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') int? muscularSoreness,
    @JsonKey(name: 'injury_risk') bool? injuryRisk,
    @JsonKey(name: 'weather_condition') String? weatherCondition,
    int? distance,
    @JsonKey(name: 'calories_burned') int? caloriesBurned,
    bool completed,
    @JsonKey(name: 'skipped_reason') String? skippedReason,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'voice_sentiment') double? voiceSentiment,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$ExerciseLogModelCopyWithImpl<$Res, $Val extends ExerciseLogModel>
    implements $ExerciseLogModelCopyWith<$Res> {
  _$ExerciseLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? activityType = null,
    Object? duration = null,
    Object? timestamp = null,
    Object? rpe = null,
    Object? postActivityEnergy = freezed,
    Object? focusAreas = freezed,
    Object? sleepQualityBefore = freezed,
    Object? muscularSoreness = freezed,
    Object? injuryRisk = freezed,
    Object? weatherCondition = freezed,
    Object? distance = freezed,
    Object? caloriesBurned = freezed,
    Object? completed = null,
    Object? skippedReason = freezed,
    Object? voiceTranscript = freezed,
    Object? voiceSentiment = freezed,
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
            activityType: null == activityType
                ? _value.activityType
                : activityType // ignore: cast_nullable_to_non_nullable
                      as String,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as int,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            rpe: null == rpe
                ? _value.rpe
                : rpe // ignore: cast_nullable_to_non_nullable
                      as int,
            postActivityEnergy: freezed == postActivityEnergy
                ? _value.postActivityEnergy
                : postActivityEnergy // ignore: cast_nullable_to_non_nullable
                      as int?,
            focusAreas: freezed == focusAreas
                ? _value.focusAreas
                : focusAreas // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            sleepQualityBefore: freezed == sleepQualityBefore
                ? _value.sleepQualityBefore
                : sleepQualityBefore // ignore: cast_nullable_to_non_nullable
                      as int?,
            muscularSoreness: freezed == muscularSoreness
                ? _value.muscularSoreness
                : muscularSoreness // ignore: cast_nullable_to_non_nullable
                      as int?,
            injuryRisk: freezed == injuryRisk
                ? _value.injuryRisk
                : injuryRisk // ignore: cast_nullable_to_non_nullable
                      as bool?,
            weatherCondition: freezed == weatherCondition
                ? _value.weatherCondition
                : weatherCondition // ignore: cast_nullable_to_non_nullable
                      as String?,
            distance: freezed == distance
                ? _value.distance
                : distance // ignore: cast_nullable_to_non_nullable
                      as int?,
            caloriesBurned: freezed == caloriesBurned
                ? _value.caloriesBurned
                : caloriesBurned // ignore: cast_nullable_to_non_nullable
                      as int?,
            completed: null == completed
                ? _value.completed
                : completed // ignore: cast_nullable_to_non_nullable
                      as bool,
            skippedReason: freezed == skippedReason
                ? _value.skippedReason
                : skippedReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            voiceTranscript: freezed == voiceTranscript
                ? _value.voiceTranscript
                : voiceTranscript // ignore: cast_nullable_to_non_nullable
                      as String?,
            voiceSentiment: freezed == voiceSentiment
                ? _value.voiceSentiment
                : voiceSentiment // ignore: cast_nullable_to_non_nullable
                      as double?,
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
abstract class _$$ExerciseLogModelImplCopyWith<$Res>
    implements $ExerciseLogModelCopyWith<$Res> {
  factory _$$ExerciseLogModelImplCopyWith(
    _$ExerciseLogModelImpl value,
    $Res Function(_$ExerciseLogModelImpl) then,
  ) = __$$ExerciseLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'activity_type') String activityType,
    int duration,
    DateTime timestamp,
    int rpe,
    @JsonKey(name: 'post_activity_energy') int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') int? muscularSoreness,
    @JsonKey(name: 'injury_risk') bool? injuryRisk,
    @JsonKey(name: 'weather_condition') String? weatherCondition,
    int? distance,
    @JsonKey(name: 'calories_burned') int? caloriesBurned,
    bool completed,
    @JsonKey(name: 'skipped_reason') String? skippedReason,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'voice_sentiment') double? voiceSentiment,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$ExerciseLogModelImplCopyWithImpl<$Res>
    extends _$ExerciseLogModelCopyWithImpl<$Res, _$ExerciseLogModelImpl>
    implements _$$ExerciseLogModelImplCopyWith<$Res> {
  __$$ExerciseLogModelImplCopyWithImpl(
    _$ExerciseLogModelImpl _value,
    $Res Function(_$ExerciseLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExerciseLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? activityType = null,
    Object? duration = null,
    Object? timestamp = null,
    Object? rpe = null,
    Object? postActivityEnergy = freezed,
    Object? focusAreas = freezed,
    Object? sleepQualityBefore = freezed,
    Object? muscularSoreness = freezed,
    Object? injuryRisk = freezed,
    Object? weatherCondition = freezed,
    Object? distance = freezed,
    Object? caloriesBurned = freezed,
    Object? completed = null,
    Object? skippedReason = freezed,
    Object? voiceTranscript = freezed,
    Object? voiceSentiment = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$ExerciseLogModelImpl(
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
        activityType: null == activityType
            ? _value.activityType
            : activityType // ignore: cast_nullable_to_non_nullable
                  as String,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as int,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        rpe: null == rpe
            ? _value.rpe
            : rpe // ignore: cast_nullable_to_non_nullable
                  as int,
        postActivityEnergy: freezed == postActivityEnergy
            ? _value.postActivityEnergy
            : postActivityEnergy // ignore: cast_nullable_to_non_nullable
                  as int?,
        focusAreas: freezed == focusAreas
            ? _value._focusAreas
            : focusAreas // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        sleepQualityBefore: freezed == sleepQualityBefore
            ? _value.sleepQualityBefore
            : sleepQualityBefore // ignore: cast_nullable_to_non_nullable
                  as int?,
        muscularSoreness: freezed == muscularSoreness
            ? _value.muscularSoreness
            : muscularSoreness // ignore: cast_nullable_to_non_nullable
                  as int?,
        injuryRisk: freezed == injuryRisk
            ? _value.injuryRisk
            : injuryRisk // ignore: cast_nullable_to_non_nullable
                  as bool?,
        weatherCondition: freezed == weatherCondition
            ? _value.weatherCondition
            : weatherCondition // ignore: cast_nullable_to_non_nullable
                  as String?,
        distance: freezed == distance
            ? _value.distance
            : distance // ignore: cast_nullable_to_non_nullable
                  as int?,
        caloriesBurned: freezed == caloriesBurned
            ? _value.caloriesBurned
            : caloriesBurned // ignore: cast_nullable_to_non_nullable
                  as int?,
        completed: null == completed
            ? _value.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
        skippedReason: freezed == skippedReason
            ? _value.skippedReason
            : skippedReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        voiceTranscript: freezed == voiceTranscript
            ? _value.voiceTranscript
            : voiceTranscript // ignore: cast_nullable_to_non_nullable
                  as String?,
        voiceSentiment: freezed == voiceSentiment
            ? _value.voiceSentiment
            : voiceSentiment // ignore: cast_nullable_to_non_nullable
                  as double?,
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
class _$ExerciseLogModelImpl implements _ExerciseLogModel {
  const _$ExerciseLogModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_id') required this.habitId,
    @JsonKey(name: 'activity_type') required this.activityType,
    required this.duration,
    required this.timestamp,
    required this.rpe,
    @JsonKey(name: 'post_activity_energy') this.postActivityEnergy,
    @JsonKey(name: 'focus_areas') final List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') this.sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') this.muscularSoreness,
    @JsonKey(name: 'injury_risk') this.injuryRisk,
    @JsonKey(name: 'weather_condition') this.weatherCondition,
    this.distance,
    @JsonKey(name: 'calories_burned') this.caloriesBurned,
    required this.completed,
    @JsonKey(name: 'skipped_reason') this.skippedReason,
    @JsonKey(name: 'voice_transcript') this.voiceTranscript,
    @JsonKey(name: 'voice_sentiment') this.voiceSentiment,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : _focusAreas = focusAreas;

  factory _$ExerciseLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseLogModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'habit_id')
  final String habitId;
  // Core fields
  @override
  @JsonKey(name: 'activity_type')
  final String activityType;
  // Yoga, HIIT, Cardio, Lifting, Walking
  @override
  final int duration;
  // Minutes
  @override
  final DateTime timestamp;
  // Critical AI fields
  @override
  final int rpe;
  // Rate of Perceived Exertion (1-10) - CRUCIAL for AI
  @override
  @JsonKey(name: 'post_activity_energy')
  final int? postActivityEnergy;
  // 1-5 (energized vs drained)
  final List<String>? _focusAreas;
  // 1-5 (energized vs drained)
  @override
  @JsonKey(name: 'focus_areas')
  List<String>? get focusAreas {
    final value = _focusAreas;
    if (value == null) return null;
    if (_focusAreas is EqualUnmodifiableListView) return _focusAreas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // Legs, Mobility, Mindfulness
  // Recovery & context
  @override
  @JsonKey(name: 'sleep_quality_before')
  final int? sleepQualityBefore;
  // 1-10
  @override
  @JsonKey(name: 'muscular_soreness')
  final int? muscularSoreness;
  // 1-10
  @override
  @JsonKey(name: 'injury_risk')
  final bool? injuryRisk;
  @override
  @JsonKey(name: 'weather_condition')
  final String? weatherCondition;
  // hot, cold, ideal
  // Session details
  @override
  final int? distance;
  // km
  @override
  @JsonKey(name: 'calories_burned')
  final int? caloriesBurned;
  @override
  final bool completed;
  @override
  @JsonKey(name: 'skipped_reason')
  final String? skippedReason;
  // Voice & sentiment
  @override
  @JsonKey(name: 'voice_transcript')
  final String? voiceTranscript;
  @override
  @JsonKey(name: 'voice_sentiment')
  final double? voiceSentiment;
  // -1.0 to 1.0
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'ExerciseLogModel(id: $id, userId: $userId, habitId: $habitId, activityType: $activityType, duration: $duration, timestamp: $timestamp, rpe: $rpe, postActivityEnergy: $postActivityEnergy, focusAreas: $focusAreas, sleepQualityBefore: $sleepQualityBefore, muscularSoreness: $muscularSoreness, injuryRisk: $injuryRisk, weatherCondition: $weatherCondition, distance: $distance, caloriesBurned: $caloriesBurned, completed: $completed, skippedReason: $skippedReason, voiceTranscript: $voiceTranscript, voiceSentiment: $voiceSentiment, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.activityType, activityType) ||
                other.activityType == activityType) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.rpe, rpe) || other.rpe == rpe) &&
            (identical(other.postActivityEnergy, postActivityEnergy) ||
                other.postActivityEnergy == postActivityEnergy) &&
            const DeepCollectionEquality().equals(
              other._focusAreas,
              _focusAreas,
            ) &&
            (identical(other.sleepQualityBefore, sleepQualityBefore) ||
                other.sleepQualityBefore == sleepQualityBefore) &&
            (identical(other.muscularSoreness, muscularSoreness) ||
                other.muscularSoreness == muscularSoreness) &&
            (identical(other.injuryRisk, injuryRisk) ||
                other.injuryRisk == injuryRisk) &&
            (identical(other.weatherCondition, weatherCondition) ||
                other.weatherCondition == weatherCondition) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.caloriesBurned, caloriesBurned) ||
                other.caloriesBurned == caloriesBurned) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.skippedReason, skippedReason) ||
                other.skippedReason == skippedReason) &&
            (identical(other.voiceTranscript, voiceTranscript) ||
                other.voiceTranscript == voiceTranscript) &&
            (identical(other.voiceSentiment, voiceSentiment) ||
                other.voiceSentiment == voiceSentiment) &&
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
    activityType,
    duration,
    timestamp,
    rpe,
    postActivityEnergy,
    const DeepCollectionEquality().hash(_focusAreas),
    sleepQualityBefore,
    muscularSoreness,
    injuryRisk,
    weatherCondition,
    distance,
    caloriesBurned,
    completed,
    skippedReason,
    voiceTranscript,
    voiceSentiment,
    createdAt,
  ]);

  /// Create a copy of ExerciseLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseLogModelImplCopyWith<_$ExerciseLogModelImpl> get copyWith =>
      __$$ExerciseLogModelImplCopyWithImpl<_$ExerciseLogModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseLogModelImplToJson(this);
  }
}

abstract class _ExerciseLogModel implements ExerciseLogModel {
  const factory _ExerciseLogModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_id') required final String habitId,
    @JsonKey(name: 'activity_type') required final String activityType,
    required final int duration,
    required final DateTime timestamp,
    required final int rpe,
    @JsonKey(name: 'post_activity_energy') final int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') final List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') final int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') final int? muscularSoreness,
    @JsonKey(name: 'injury_risk') final bool? injuryRisk,
    @JsonKey(name: 'weather_condition') final String? weatherCondition,
    final int? distance,
    @JsonKey(name: 'calories_burned') final int? caloriesBurned,
    required final bool completed,
    @JsonKey(name: 'skipped_reason') final String? skippedReason,
    @JsonKey(name: 'voice_transcript') final String? voiceTranscript,
    @JsonKey(name: 'voice_sentiment') final double? voiceSentiment,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$ExerciseLogModelImpl;

  factory _ExerciseLogModel.fromJson(Map<String, dynamic> json) =
      _$ExerciseLogModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'habit_id')
  String get habitId; // Core fields
  @override
  @JsonKey(name: 'activity_type')
  String get activityType; // Yoga, HIIT, Cardio, Lifting, Walking
  @override
  int get duration; // Minutes
  @override
  DateTime get timestamp; // Critical AI fields
  @override
  int get rpe; // Rate of Perceived Exertion (1-10) - CRUCIAL for AI
  @override
  @JsonKey(name: 'post_activity_energy')
  int? get postActivityEnergy; // 1-5 (energized vs drained)
  @override
  @JsonKey(name: 'focus_areas')
  List<String>? get focusAreas; // Legs, Mobility, Mindfulness
  // Recovery & context
  @override
  @JsonKey(name: 'sleep_quality_before')
  int? get sleepQualityBefore; // 1-10
  @override
  @JsonKey(name: 'muscular_soreness')
  int? get muscularSoreness; // 1-10
  @override
  @JsonKey(name: 'injury_risk')
  bool? get injuryRisk;
  @override
  @JsonKey(name: 'weather_condition')
  String? get weatherCondition; // hot, cold, ideal
  // Session details
  @override
  int? get distance; // km
  @override
  @JsonKey(name: 'calories_burned')
  int? get caloriesBurned;
  @override
  bool get completed;
  @override
  @JsonKey(name: 'skipped_reason')
  String? get skippedReason; // Voice & sentiment
  @override
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript;
  @override
  @JsonKey(name: 'voice_sentiment')
  double? get voiceSentiment; // -1.0 to 1.0
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of ExerciseLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseLogModelImplCopyWith<_$ExerciseLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateExerciseLogDto _$CreateExerciseLogDtoFromJson(Map<String, dynamic> json) {
  return _CreateExerciseLogDto.fromJson(json);
}

/// @nodoc
mixin _$CreateExerciseLogDto {
  @JsonKey(name: 'activity_type')
  String get activityType => throw _privateConstructorUsedError;
  int get duration => throw _privateConstructorUsedError;
  int get rpe => throw _privateConstructorUsedError;
  @JsonKey(name: 'post_activity_energy')
  int? get postActivityEnergy => throw _privateConstructorUsedError;
  @JsonKey(name: 'focus_areas')
  List<String>? get focusAreas => throw _privateConstructorUsedError;
  @JsonKey(name: 'sleep_quality_before')
  int? get sleepQualityBefore => throw _privateConstructorUsedError;
  @JsonKey(name: 'muscular_soreness')
  int? get muscularSoreness => throw _privateConstructorUsedError;
  @JsonKey(name: 'injury_risk')
  bool? get injuryRisk => throw _privateConstructorUsedError;
  @JsonKey(name: 'weather_condition')
  String? get weatherCondition => throw _privateConstructorUsedError;
  int? get distance => throw _privateConstructorUsedError;
  @JsonKey(name: 'calories_burned')
  int? get caloriesBurned => throw _privateConstructorUsedError;
  bool get completed => throw _privateConstructorUsedError;
  @JsonKey(name: 'skipped_reason')
  String? get skippedReason => throw _privateConstructorUsedError;

  /// Serializes this CreateExerciseLogDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateExerciseLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateExerciseLogDtoCopyWith<CreateExerciseLogDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateExerciseLogDtoCopyWith<$Res> {
  factory $CreateExerciseLogDtoCopyWith(
    CreateExerciseLogDto value,
    $Res Function(CreateExerciseLogDto) then,
  ) = _$CreateExerciseLogDtoCopyWithImpl<$Res, CreateExerciseLogDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'activity_type') String activityType,
    int duration,
    int rpe,
    @JsonKey(name: 'post_activity_energy') int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') int? muscularSoreness,
    @JsonKey(name: 'injury_risk') bool? injuryRisk,
    @JsonKey(name: 'weather_condition') String? weatherCondition,
    int? distance,
    @JsonKey(name: 'calories_burned') int? caloriesBurned,
    bool completed,
    @JsonKey(name: 'skipped_reason') String? skippedReason,
  });
}

/// @nodoc
class _$CreateExerciseLogDtoCopyWithImpl<
  $Res,
  $Val extends CreateExerciseLogDto
>
    implements $CreateExerciseLogDtoCopyWith<$Res> {
  _$CreateExerciseLogDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateExerciseLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityType = null,
    Object? duration = null,
    Object? rpe = null,
    Object? postActivityEnergy = freezed,
    Object? focusAreas = freezed,
    Object? sleepQualityBefore = freezed,
    Object? muscularSoreness = freezed,
    Object? injuryRisk = freezed,
    Object? weatherCondition = freezed,
    Object? distance = freezed,
    Object? caloriesBurned = freezed,
    Object? completed = null,
    Object? skippedReason = freezed,
  }) {
    return _then(
      _value.copyWith(
            activityType: null == activityType
                ? _value.activityType
                : activityType // ignore: cast_nullable_to_non_nullable
                      as String,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as int,
            rpe: null == rpe
                ? _value.rpe
                : rpe // ignore: cast_nullable_to_non_nullable
                      as int,
            postActivityEnergy: freezed == postActivityEnergy
                ? _value.postActivityEnergy
                : postActivityEnergy // ignore: cast_nullable_to_non_nullable
                      as int?,
            focusAreas: freezed == focusAreas
                ? _value.focusAreas
                : focusAreas // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            sleepQualityBefore: freezed == sleepQualityBefore
                ? _value.sleepQualityBefore
                : sleepQualityBefore // ignore: cast_nullable_to_non_nullable
                      as int?,
            muscularSoreness: freezed == muscularSoreness
                ? _value.muscularSoreness
                : muscularSoreness // ignore: cast_nullable_to_non_nullable
                      as int?,
            injuryRisk: freezed == injuryRisk
                ? _value.injuryRisk
                : injuryRisk // ignore: cast_nullable_to_non_nullable
                      as bool?,
            weatherCondition: freezed == weatherCondition
                ? _value.weatherCondition
                : weatherCondition // ignore: cast_nullable_to_non_nullable
                      as String?,
            distance: freezed == distance
                ? _value.distance
                : distance // ignore: cast_nullable_to_non_nullable
                      as int?,
            caloriesBurned: freezed == caloriesBurned
                ? _value.caloriesBurned
                : caloriesBurned // ignore: cast_nullable_to_non_nullable
                      as int?,
            completed: null == completed
                ? _value.completed
                : completed // ignore: cast_nullable_to_non_nullable
                      as bool,
            skippedReason: freezed == skippedReason
                ? _value.skippedReason
                : skippedReason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateExerciseLogDtoImplCopyWith<$Res>
    implements $CreateExerciseLogDtoCopyWith<$Res> {
  factory _$$CreateExerciseLogDtoImplCopyWith(
    _$CreateExerciseLogDtoImpl value,
    $Res Function(_$CreateExerciseLogDtoImpl) then,
  ) = __$$CreateExerciseLogDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'activity_type') String activityType,
    int duration,
    int rpe,
    @JsonKey(name: 'post_activity_energy') int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') int? muscularSoreness,
    @JsonKey(name: 'injury_risk') bool? injuryRisk,
    @JsonKey(name: 'weather_condition') String? weatherCondition,
    int? distance,
    @JsonKey(name: 'calories_burned') int? caloriesBurned,
    bool completed,
    @JsonKey(name: 'skipped_reason') String? skippedReason,
  });
}

/// @nodoc
class __$$CreateExerciseLogDtoImplCopyWithImpl<$Res>
    extends _$CreateExerciseLogDtoCopyWithImpl<$Res, _$CreateExerciseLogDtoImpl>
    implements _$$CreateExerciseLogDtoImplCopyWith<$Res> {
  __$$CreateExerciseLogDtoImplCopyWithImpl(
    _$CreateExerciseLogDtoImpl _value,
    $Res Function(_$CreateExerciseLogDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateExerciseLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityType = null,
    Object? duration = null,
    Object? rpe = null,
    Object? postActivityEnergy = freezed,
    Object? focusAreas = freezed,
    Object? sleepQualityBefore = freezed,
    Object? muscularSoreness = freezed,
    Object? injuryRisk = freezed,
    Object? weatherCondition = freezed,
    Object? distance = freezed,
    Object? caloriesBurned = freezed,
    Object? completed = null,
    Object? skippedReason = freezed,
  }) {
    return _then(
      _$CreateExerciseLogDtoImpl(
        activityType: null == activityType
            ? _value.activityType
            : activityType // ignore: cast_nullable_to_non_nullable
                  as String,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as int,
        rpe: null == rpe
            ? _value.rpe
            : rpe // ignore: cast_nullable_to_non_nullable
                  as int,
        postActivityEnergy: freezed == postActivityEnergy
            ? _value.postActivityEnergy
            : postActivityEnergy // ignore: cast_nullable_to_non_nullable
                  as int?,
        focusAreas: freezed == focusAreas
            ? _value._focusAreas
            : focusAreas // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        sleepQualityBefore: freezed == sleepQualityBefore
            ? _value.sleepQualityBefore
            : sleepQualityBefore // ignore: cast_nullable_to_non_nullable
                  as int?,
        muscularSoreness: freezed == muscularSoreness
            ? _value.muscularSoreness
            : muscularSoreness // ignore: cast_nullable_to_non_nullable
                  as int?,
        injuryRisk: freezed == injuryRisk
            ? _value.injuryRisk
            : injuryRisk // ignore: cast_nullable_to_non_nullable
                  as bool?,
        weatherCondition: freezed == weatherCondition
            ? _value.weatherCondition
            : weatherCondition // ignore: cast_nullable_to_non_nullable
                  as String?,
        distance: freezed == distance
            ? _value.distance
            : distance // ignore: cast_nullable_to_non_nullable
                  as int?,
        caloriesBurned: freezed == caloriesBurned
            ? _value.caloriesBurned
            : caloriesBurned // ignore: cast_nullable_to_non_nullable
                  as int?,
        completed: null == completed
            ? _value.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
        skippedReason: freezed == skippedReason
            ? _value.skippedReason
            : skippedReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateExerciseLogDtoImpl implements _CreateExerciseLogDto {
  const _$CreateExerciseLogDtoImpl({
    @JsonKey(name: 'activity_type') required this.activityType,
    required this.duration,
    required this.rpe,
    @JsonKey(name: 'post_activity_energy') this.postActivityEnergy,
    @JsonKey(name: 'focus_areas') final List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') this.sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') this.muscularSoreness,
    @JsonKey(name: 'injury_risk') this.injuryRisk,
    @JsonKey(name: 'weather_condition') this.weatherCondition,
    this.distance,
    @JsonKey(name: 'calories_burned') this.caloriesBurned,
    this.completed = true,
    @JsonKey(name: 'skipped_reason') this.skippedReason,
  }) : _focusAreas = focusAreas;

  factory _$CreateExerciseLogDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateExerciseLogDtoImplFromJson(json);

  @override
  @JsonKey(name: 'activity_type')
  final String activityType;
  @override
  final int duration;
  @override
  final int rpe;
  @override
  @JsonKey(name: 'post_activity_energy')
  final int? postActivityEnergy;
  final List<String>? _focusAreas;
  @override
  @JsonKey(name: 'focus_areas')
  List<String>? get focusAreas {
    final value = _focusAreas;
    if (value == null) return null;
    if (_focusAreas is EqualUnmodifiableListView) return _focusAreas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'sleep_quality_before')
  final int? sleepQualityBefore;
  @override
  @JsonKey(name: 'muscular_soreness')
  final int? muscularSoreness;
  @override
  @JsonKey(name: 'injury_risk')
  final bool? injuryRisk;
  @override
  @JsonKey(name: 'weather_condition')
  final String? weatherCondition;
  @override
  final int? distance;
  @override
  @JsonKey(name: 'calories_burned')
  final int? caloriesBurned;
  @override
  @JsonKey()
  final bool completed;
  @override
  @JsonKey(name: 'skipped_reason')
  final String? skippedReason;

  @override
  String toString() {
    return 'CreateExerciseLogDto(activityType: $activityType, duration: $duration, rpe: $rpe, postActivityEnergy: $postActivityEnergy, focusAreas: $focusAreas, sleepQualityBefore: $sleepQualityBefore, muscularSoreness: $muscularSoreness, injuryRisk: $injuryRisk, weatherCondition: $weatherCondition, distance: $distance, caloriesBurned: $caloriesBurned, completed: $completed, skippedReason: $skippedReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateExerciseLogDtoImpl &&
            (identical(other.activityType, activityType) ||
                other.activityType == activityType) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.rpe, rpe) || other.rpe == rpe) &&
            (identical(other.postActivityEnergy, postActivityEnergy) ||
                other.postActivityEnergy == postActivityEnergy) &&
            const DeepCollectionEquality().equals(
              other._focusAreas,
              _focusAreas,
            ) &&
            (identical(other.sleepQualityBefore, sleepQualityBefore) ||
                other.sleepQualityBefore == sleepQualityBefore) &&
            (identical(other.muscularSoreness, muscularSoreness) ||
                other.muscularSoreness == muscularSoreness) &&
            (identical(other.injuryRisk, injuryRisk) ||
                other.injuryRisk == injuryRisk) &&
            (identical(other.weatherCondition, weatherCondition) ||
                other.weatherCondition == weatherCondition) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.caloriesBurned, caloriesBurned) ||
                other.caloriesBurned == caloriesBurned) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.skippedReason, skippedReason) ||
                other.skippedReason == skippedReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityType,
    duration,
    rpe,
    postActivityEnergy,
    const DeepCollectionEquality().hash(_focusAreas),
    sleepQualityBefore,
    muscularSoreness,
    injuryRisk,
    weatherCondition,
    distance,
    caloriesBurned,
    completed,
    skippedReason,
  );

  /// Create a copy of CreateExerciseLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateExerciseLogDtoImplCopyWith<_$CreateExerciseLogDtoImpl>
  get copyWith =>
      __$$CreateExerciseLogDtoImplCopyWithImpl<_$CreateExerciseLogDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateExerciseLogDtoImplToJson(this);
  }
}

abstract class _CreateExerciseLogDto implements CreateExerciseLogDto {
  const factory _CreateExerciseLogDto({
    @JsonKey(name: 'activity_type') required final String activityType,
    required final int duration,
    required final int rpe,
    @JsonKey(name: 'post_activity_energy') final int? postActivityEnergy,
    @JsonKey(name: 'focus_areas') final List<String>? focusAreas,
    @JsonKey(name: 'sleep_quality_before') final int? sleepQualityBefore,
    @JsonKey(name: 'muscular_soreness') final int? muscularSoreness,
    @JsonKey(name: 'injury_risk') final bool? injuryRisk,
    @JsonKey(name: 'weather_condition') final String? weatherCondition,
    final int? distance,
    @JsonKey(name: 'calories_burned') final int? caloriesBurned,
    final bool completed,
    @JsonKey(name: 'skipped_reason') final String? skippedReason,
  }) = _$CreateExerciseLogDtoImpl;

  factory _CreateExerciseLogDto.fromJson(Map<String, dynamic> json) =
      _$CreateExerciseLogDtoImpl.fromJson;

  @override
  @JsonKey(name: 'activity_type')
  String get activityType;
  @override
  int get duration;
  @override
  int get rpe;
  @override
  @JsonKey(name: 'post_activity_energy')
  int? get postActivityEnergy;
  @override
  @JsonKey(name: 'focus_areas')
  List<String>? get focusAreas;
  @override
  @JsonKey(name: 'sleep_quality_before')
  int? get sleepQualityBefore;
  @override
  @JsonKey(name: 'muscular_soreness')
  int? get muscularSoreness;
  @override
  @JsonKey(name: 'injury_risk')
  bool? get injuryRisk;
  @override
  @JsonKey(name: 'weather_condition')
  String? get weatherCondition;
  @override
  int? get distance;
  @override
  @JsonKey(name: 'calories_burned')
  int? get caloriesBurned;
  @override
  bool get completed;
  @override
  @JsonKey(name: 'skipped_reason')
  String? get skippedReason;

  /// Create a copy of CreateExerciseLogDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateExerciseLogDtoImplCopyWith<_$CreateExerciseLogDtoImpl>
  get copyWith => throw _privateConstructorUsedError;
}
