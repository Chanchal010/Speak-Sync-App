// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sleep_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SleepLogModel _$SleepLogModelFromJson(Map<String, dynamic> json) {
  return _SleepLogModel.fromJson(json);
}

/// @nodoc
mixin _$SleepLogModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_id')
  String get habitId => throw _privateConstructorUsedError; // Core sleep data
  DateTime get bedtime => throw _privateConstructorUsedError;
  @JsonKey(name: 'wake_time')
  DateTime get wakeTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'sleep_latency')
  int? get sleepLatency => throw _privateConstructorUsedError; // Minutes to fall asleep
  @JsonKey(name: 'grogginess_level')
  int? get grogginessLevel => throw _privateConstructorUsedError; // 1-10 (difficulty waking up) - CRUCIAL
  @JsonKey(name: 'sleep_debt')
  double? get sleepDebt => throw _privateConstructorUsedError; // Hours - rolling average of missed sleep
  // Sleep quality
  @JsonKey(name: 'sleep_quality')
  int get sleepQuality => throw _privateConstructorUsedError; // 1-10
  int? get interruptions => throw _privateConstructorUsedError; // Wake-up count
  @JsonKey(name: 'dream_activity')
  String? get dreamActivity => throw _privateConstructorUsedError; // vivid, none, nightmare
  // Context (CRUCIAL for AI)
  @JsonKey(name: 'pre_sleep_activity')
  String? get preSleepActivity => throw _privateConstructorUsedError; // Coding, Reading, Phone
  @JsonKey(name: 'room_temperature')
  double? get roomTemperature => throw _privateConstructorUsedError; // Celsius
  @JsonKey(name: 'screen_time_before')
  int? get screenTimeBefore => throw _privateConstructorUsedError; // Minutes before bed
  @JsonKey(name: 'caffeine_hours_before_bed')
  double? get caffeineHoursBeforeBed => throw _privateConstructorUsedError;
  @JsonKey(name: 'exercise_hours_before_bed')
  double? get exerciseHoursBeforeBed => throw _privateConstructorUsedError; // Calculated fields
  @JsonKey(name: 'total_sleep_hours')
  double? get totalSleepHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'sleep_efficiency')
  double? get sleepEfficiency => throw _privateConstructorUsedError; // Percentage
  // Voice & context
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript => throw _privateConstructorUsedError;
  @JsonKey(name: 'morning_mood')
  String? get morningMood => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this SleepLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SleepLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SleepLogModelCopyWith<SleepLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SleepLogModelCopyWith<$Res> {
  factory $SleepLogModelCopyWith(
    SleepLogModel value,
    $Res Function(SleepLogModel) then,
  ) = _$SleepLogModelCopyWithImpl<$Res, SleepLogModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    DateTime bedtime,
    @JsonKey(name: 'wake_time') DateTime wakeTime,
    @JsonKey(name: 'sleep_latency') int? sleepLatency,
    @JsonKey(name: 'grogginess_level') int? grogginessLevel,
    @JsonKey(name: 'sleep_debt') double? sleepDebt,
    @JsonKey(name: 'sleep_quality') int sleepQuality,
    int? interruptions,
    @JsonKey(name: 'dream_activity') String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') String? preSleepActivity,
    @JsonKey(name: 'room_temperature') double? roomTemperature,
    @JsonKey(name: 'screen_time_before') int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') double? exerciseHoursBeforeBed,
    @JsonKey(name: 'total_sleep_hours') double? totalSleepHours,
    @JsonKey(name: 'sleep_efficiency') double? sleepEfficiency,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'morning_mood') String? morningMood,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$SleepLogModelCopyWithImpl<$Res, $Val extends SleepLogModel>
    implements $SleepLogModelCopyWith<$Res> {
  _$SleepLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SleepLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? bedtime = null,
    Object? wakeTime = null,
    Object? sleepLatency = freezed,
    Object? grogginessLevel = freezed,
    Object? sleepDebt = freezed,
    Object? sleepQuality = null,
    Object? interruptions = freezed,
    Object? dreamActivity = freezed,
    Object? preSleepActivity = freezed,
    Object? roomTemperature = freezed,
    Object? screenTimeBefore = freezed,
    Object? caffeineHoursBeforeBed = freezed,
    Object? exerciseHoursBeforeBed = freezed,
    Object? totalSleepHours = freezed,
    Object? sleepEfficiency = freezed,
    Object? voiceTranscript = freezed,
    Object? morningMood = freezed,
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
            bedtime: null == bedtime
                ? _value.bedtime
                : bedtime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            wakeTime: null == wakeTime
                ? _value.wakeTime
                : wakeTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            sleepLatency: freezed == sleepLatency
                ? _value.sleepLatency
                : sleepLatency // ignore: cast_nullable_to_non_nullable
                      as int?,
            grogginessLevel: freezed == grogginessLevel
                ? _value.grogginessLevel
                : grogginessLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            sleepDebt: freezed == sleepDebt
                ? _value.sleepDebt
                : sleepDebt // ignore: cast_nullable_to_non_nullable
                      as double?,
            sleepQuality: null == sleepQuality
                ? _value.sleepQuality
                : sleepQuality // ignore: cast_nullable_to_non_nullable
                      as int,
            interruptions: freezed == interruptions
                ? _value.interruptions
                : interruptions // ignore: cast_nullable_to_non_nullable
                      as int?,
            dreamActivity: freezed == dreamActivity
                ? _value.dreamActivity
                : dreamActivity // ignore: cast_nullable_to_non_nullable
                      as String?,
            preSleepActivity: freezed == preSleepActivity
                ? _value.preSleepActivity
                : preSleepActivity // ignore: cast_nullable_to_non_nullable
                      as String?,
            roomTemperature: freezed == roomTemperature
                ? _value.roomTemperature
                : roomTemperature // ignore: cast_nullable_to_non_nullable
                      as double?,
            screenTimeBefore: freezed == screenTimeBefore
                ? _value.screenTimeBefore
                : screenTimeBefore // ignore: cast_nullable_to_non_nullable
                      as int?,
            caffeineHoursBeforeBed: freezed == caffeineHoursBeforeBed
                ? _value.caffeineHoursBeforeBed
                : caffeineHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                      as double?,
            exerciseHoursBeforeBed: freezed == exerciseHoursBeforeBed
                ? _value.exerciseHoursBeforeBed
                : exerciseHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                      as double?,
            totalSleepHours: freezed == totalSleepHours
                ? _value.totalSleepHours
                : totalSleepHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            sleepEfficiency: freezed == sleepEfficiency
                ? _value.sleepEfficiency
                : sleepEfficiency // ignore: cast_nullable_to_non_nullable
                      as double?,
            voiceTranscript: freezed == voiceTranscript
                ? _value.voiceTranscript
                : voiceTranscript // ignore: cast_nullable_to_non_nullable
                      as String?,
            morningMood: freezed == morningMood
                ? _value.morningMood
                : morningMood // ignore: cast_nullable_to_non_nullable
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
abstract class _$$SleepLogModelImplCopyWith<$Res>
    implements $SleepLogModelCopyWith<$Res> {
  factory _$$SleepLogModelImplCopyWith(
    _$SleepLogModelImpl value,
    $Res Function(_$SleepLogModelImpl) then,
  ) = __$$SleepLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    DateTime bedtime,
    @JsonKey(name: 'wake_time') DateTime wakeTime,
    @JsonKey(name: 'sleep_latency') int? sleepLatency,
    @JsonKey(name: 'grogginess_level') int? grogginessLevel,
    @JsonKey(name: 'sleep_debt') double? sleepDebt,
    @JsonKey(name: 'sleep_quality') int sleepQuality,
    int? interruptions,
    @JsonKey(name: 'dream_activity') String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') String? preSleepActivity,
    @JsonKey(name: 'room_temperature') double? roomTemperature,
    @JsonKey(name: 'screen_time_before') int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') double? exerciseHoursBeforeBed,
    @JsonKey(name: 'total_sleep_hours') double? totalSleepHours,
    @JsonKey(name: 'sleep_efficiency') double? sleepEfficiency,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'morning_mood') String? morningMood,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$SleepLogModelImplCopyWithImpl<$Res>
    extends _$SleepLogModelCopyWithImpl<$Res, _$SleepLogModelImpl>
    implements _$$SleepLogModelImplCopyWith<$Res> {
  __$$SleepLogModelImplCopyWithImpl(
    _$SleepLogModelImpl _value,
    $Res Function(_$SleepLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SleepLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? bedtime = null,
    Object? wakeTime = null,
    Object? sleepLatency = freezed,
    Object? grogginessLevel = freezed,
    Object? sleepDebt = freezed,
    Object? sleepQuality = null,
    Object? interruptions = freezed,
    Object? dreamActivity = freezed,
    Object? preSleepActivity = freezed,
    Object? roomTemperature = freezed,
    Object? screenTimeBefore = freezed,
    Object? caffeineHoursBeforeBed = freezed,
    Object? exerciseHoursBeforeBed = freezed,
    Object? totalSleepHours = freezed,
    Object? sleepEfficiency = freezed,
    Object? voiceTranscript = freezed,
    Object? morningMood = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$SleepLogModelImpl(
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
        bedtime: null == bedtime
            ? _value.bedtime
            : bedtime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        wakeTime: null == wakeTime
            ? _value.wakeTime
            : wakeTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        sleepLatency: freezed == sleepLatency
            ? _value.sleepLatency
            : sleepLatency // ignore: cast_nullable_to_non_nullable
                  as int?,
        grogginessLevel: freezed == grogginessLevel
            ? _value.grogginessLevel
            : grogginessLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        sleepDebt: freezed == sleepDebt
            ? _value.sleepDebt
            : sleepDebt // ignore: cast_nullable_to_non_nullable
                  as double?,
        sleepQuality: null == sleepQuality
            ? _value.sleepQuality
            : sleepQuality // ignore: cast_nullable_to_non_nullable
                  as int,
        interruptions: freezed == interruptions
            ? _value.interruptions
            : interruptions // ignore: cast_nullable_to_non_nullable
                  as int?,
        dreamActivity: freezed == dreamActivity
            ? _value.dreamActivity
            : dreamActivity // ignore: cast_nullable_to_non_nullable
                  as String?,
        preSleepActivity: freezed == preSleepActivity
            ? _value.preSleepActivity
            : preSleepActivity // ignore: cast_nullable_to_non_nullable
                  as String?,
        roomTemperature: freezed == roomTemperature
            ? _value.roomTemperature
            : roomTemperature // ignore: cast_nullable_to_non_nullable
                  as double?,
        screenTimeBefore: freezed == screenTimeBefore
            ? _value.screenTimeBefore
            : screenTimeBefore // ignore: cast_nullable_to_non_nullable
                  as int?,
        caffeineHoursBeforeBed: freezed == caffeineHoursBeforeBed
            ? _value.caffeineHoursBeforeBed
            : caffeineHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                  as double?,
        exerciseHoursBeforeBed: freezed == exerciseHoursBeforeBed
            ? _value.exerciseHoursBeforeBed
            : exerciseHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                  as double?,
        totalSleepHours: freezed == totalSleepHours
            ? _value.totalSleepHours
            : totalSleepHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        sleepEfficiency: freezed == sleepEfficiency
            ? _value.sleepEfficiency
            : sleepEfficiency // ignore: cast_nullable_to_non_nullable
                  as double?,
        voiceTranscript: freezed == voiceTranscript
            ? _value.voiceTranscript
            : voiceTranscript // ignore: cast_nullable_to_non_nullable
                  as String?,
        morningMood: freezed == morningMood
            ? _value.morningMood
            : morningMood // ignore: cast_nullable_to_non_nullable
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
class _$SleepLogModelImpl implements _SleepLogModel {
  const _$SleepLogModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_id') required this.habitId,
    required this.bedtime,
    @JsonKey(name: 'wake_time') required this.wakeTime,
    @JsonKey(name: 'sleep_latency') this.sleepLatency,
    @JsonKey(name: 'grogginess_level') this.grogginessLevel,
    @JsonKey(name: 'sleep_debt') this.sleepDebt,
    @JsonKey(name: 'sleep_quality') required this.sleepQuality,
    this.interruptions,
    @JsonKey(name: 'dream_activity') this.dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') this.preSleepActivity,
    @JsonKey(name: 'room_temperature') this.roomTemperature,
    @JsonKey(name: 'screen_time_before') this.screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') this.caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') this.exerciseHoursBeforeBed,
    @JsonKey(name: 'total_sleep_hours') this.totalSleepHours,
    @JsonKey(name: 'sleep_efficiency') this.sleepEfficiency,
    @JsonKey(name: 'voice_transcript') this.voiceTranscript,
    @JsonKey(name: 'morning_mood') this.morningMood,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$SleepLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SleepLogModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'habit_id')
  final String habitId;
  // Core sleep data
  @override
  final DateTime bedtime;
  @override
  @JsonKey(name: 'wake_time')
  final DateTime wakeTime;
  @override
  @JsonKey(name: 'sleep_latency')
  final int? sleepLatency;
  // Minutes to fall asleep
  @override
  @JsonKey(name: 'grogginess_level')
  final int? grogginessLevel;
  // 1-10 (difficulty waking up) - CRUCIAL
  @override
  @JsonKey(name: 'sleep_debt')
  final double? sleepDebt;
  // Hours - rolling average of missed sleep
  // Sleep quality
  @override
  @JsonKey(name: 'sleep_quality')
  final int sleepQuality;
  // 1-10
  @override
  final int? interruptions;
  // Wake-up count
  @override
  @JsonKey(name: 'dream_activity')
  final String? dreamActivity;
  // vivid, none, nightmare
  // Context (CRUCIAL for AI)
  @override
  @JsonKey(name: 'pre_sleep_activity')
  final String? preSleepActivity;
  // Coding, Reading, Phone
  @override
  @JsonKey(name: 'room_temperature')
  final double? roomTemperature;
  // Celsius
  @override
  @JsonKey(name: 'screen_time_before')
  final int? screenTimeBefore;
  // Minutes before bed
  @override
  @JsonKey(name: 'caffeine_hours_before_bed')
  final double? caffeineHoursBeforeBed;
  @override
  @JsonKey(name: 'exercise_hours_before_bed')
  final double? exerciseHoursBeforeBed;
  // Calculated fields
  @override
  @JsonKey(name: 'total_sleep_hours')
  final double? totalSleepHours;
  @override
  @JsonKey(name: 'sleep_efficiency')
  final double? sleepEfficiency;
  // Percentage
  // Voice & context
  @override
  @JsonKey(name: 'voice_transcript')
  final String? voiceTranscript;
  @override
  @JsonKey(name: 'morning_mood')
  final String? morningMood;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'SleepLogModel(id: $id, userId: $userId, habitId: $habitId, bedtime: $bedtime, wakeTime: $wakeTime, sleepLatency: $sleepLatency, grogginessLevel: $grogginessLevel, sleepDebt: $sleepDebt, sleepQuality: $sleepQuality, interruptions: $interruptions, dreamActivity: $dreamActivity, preSleepActivity: $preSleepActivity, roomTemperature: $roomTemperature, screenTimeBefore: $screenTimeBefore, caffeineHoursBeforeBed: $caffeineHoursBeforeBed, exerciseHoursBeforeBed: $exerciseHoursBeforeBed, totalSleepHours: $totalSleepHours, sleepEfficiency: $sleepEfficiency, voiceTranscript: $voiceTranscript, morningMood: $morningMood, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SleepLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.bedtime, bedtime) || other.bedtime == bedtime) &&
            (identical(other.wakeTime, wakeTime) ||
                other.wakeTime == wakeTime) &&
            (identical(other.sleepLatency, sleepLatency) ||
                other.sleepLatency == sleepLatency) &&
            (identical(other.grogginessLevel, grogginessLevel) ||
                other.grogginessLevel == grogginessLevel) &&
            (identical(other.sleepDebt, sleepDebt) ||
                other.sleepDebt == sleepDebt) &&
            (identical(other.sleepQuality, sleepQuality) ||
                other.sleepQuality == sleepQuality) &&
            (identical(other.interruptions, interruptions) ||
                other.interruptions == interruptions) &&
            (identical(other.dreamActivity, dreamActivity) ||
                other.dreamActivity == dreamActivity) &&
            (identical(other.preSleepActivity, preSleepActivity) ||
                other.preSleepActivity == preSleepActivity) &&
            (identical(other.roomTemperature, roomTemperature) ||
                other.roomTemperature == roomTemperature) &&
            (identical(other.screenTimeBefore, screenTimeBefore) ||
                other.screenTimeBefore == screenTimeBefore) &&
            (identical(other.caffeineHoursBeforeBed, caffeineHoursBeforeBed) ||
                other.caffeineHoursBeforeBed == caffeineHoursBeforeBed) &&
            (identical(other.exerciseHoursBeforeBed, exerciseHoursBeforeBed) ||
                other.exerciseHoursBeforeBed == exerciseHoursBeforeBed) &&
            (identical(other.totalSleepHours, totalSleepHours) ||
                other.totalSleepHours == totalSleepHours) &&
            (identical(other.sleepEfficiency, sleepEfficiency) ||
                other.sleepEfficiency == sleepEfficiency) &&
            (identical(other.voiceTranscript, voiceTranscript) ||
                other.voiceTranscript == voiceTranscript) &&
            (identical(other.morningMood, morningMood) ||
                other.morningMood == morningMood) &&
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
    bedtime,
    wakeTime,
    sleepLatency,
    grogginessLevel,
    sleepDebt,
    sleepQuality,
    interruptions,
    dreamActivity,
    preSleepActivity,
    roomTemperature,
    screenTimeBefore,
    caffeineHoursBeforeBed,
    exerciseHoursBeforeBed,
    totalSleepHours,
    sleepEfficiency,
    voiceTranscript,
    morningMood,
    createdAt,
  ]);

  /// Create a copy of SleepLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SleepLogModelImplCopyWith<_$SleepLogModelImpl> get copyWith =>
      __$$SleepLogModelImplCopyWithImpl<_$SleepLogModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SleepLogModelImplToJson(this);
  }
}

abstract class _SleepLogModel implements SleepLogModel {
  const factory _SleepLogModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_id') required final String habitId,
    required final DateTime bedtime,
    @JsonKey(name: 'wake_time') required final DateTime wakeTime,
    @JsonKey(name: 'sleep_latency') final int? sleepLatency,
    @JsonKey(name: 'grogginess_level') final int? grogginessLevel,
    @JsonKey(name: 'sleep_debt') final double? sleepDebt,
    @JsonKey(name: 'sleep_quality') required final int sleepQuality,
    final int? interruptions,
    @JsonKey(name: 'dream_activity') final String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') final String? preSleepActivity,
    @JsonKey(name: 'room_temperature') final double? roomTemperature,
    @JsonKey(name: 'screen_time_before') final int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed')
    final double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed')
    final double? exerciseHoursBeforeBed,
    @JsonKey(name: 'total_sleep_hours') final double? totalSleepHours,
    @JsonKey(name: 'sleep_efficiency') final double? sleepEfficiency,
    @JsonKey(name: 'voice_transcript') final String? voiceTranscript,
    @JsonKey(name: 'morning_mood') final String? morningMood,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$SleepLogModelImpl;

  factory _SleepLogModel.fromJson(Map<String, dynamic> json) =
      _$SleepLogModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'habit_id')
  String get habitId; // Core sleep data
  @override
  DateTime get bedtime;
  @override
  @JsonKey(name: 'wake_time')
  DateTime get wakeTime;
  @override
  @JsonKey(name: 'sleep_latency')
  int? get sleepLatency; // Minutes to fall asleep
  @override
  @JsonKey(name: 'grogginess_level')
  int? get grogginessLevel; // 1-10 (difficulty waking up) - CRUCIAL
  @override
  @JsonKey(name: 'sleep_debt')
  double? get sleepDebt; // Hours - rolling average of missed sleep
  // Sleep quality
  @override
  @JsonKey(name: 'sleep_quality')
  int get sleepQuality; // 1-10
  @override
  int? get interruptions; // Wake-up count
  @override
  @JsonKey(name: 'dream_activity')
  String? get dreamActivity; // vivid, none, nightmare
  // Context (CRUCIAL for AI)
  @override
  @JsonKey(name: 'pre_sleep_activity')
  String? get preSleepActivity; // Coding, Reading, Phone
  @override
  @JsonKey(name: 'room_temperature')
  double? get roomTemperature; // Celsius
  @override
  @JsonKey(name: 'screen_time_before')
  int? get screenTimeBefore; // Minutes before bed
  @override
  @JsonKey(name: 'caffeine_hours_before_bed')
  double? get caffeineHoursBeforeBed;
  @override
  @JsonKey(name: 'exercise_hours_before_bed')
  double? get exerciseHoursBeforeBed; // Calculated fields
  @override
  @JsonKey(name: 'total_sleep_hours')
  double? get totalSleepHours;
  @override
  @JsonKey(name: 'sleep_efficiency')
  double? get sleepEfficiency; // Percentage
  // Voice & context
  @override
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript;
  @override
  @JsonKey(name: 'morning_mood')
  String? get morningMood;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of SleepLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SleepLogModelImplCopyWith<_$SleepLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateSleepLogDto _$CreateSleepLogDtoFromJson(Map<String, dynamic> json) {
  return _CreateSleepLogDto.fromJson(json);
}

/// @nodoc
mixin _$CreateSleepLogDto {
  DateTime get bedtime => throw _privateConstructorUsedError;
  @JsonKey(name: 'wake_time')
  DateTime get wakeTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'sleep_quality')
  int get sleepQuality => throw _privateConstructorUsedError;
  @JsonKey(name: 'sleep_latency')
  int? get sleepLatency => throw _privateConstructorUsedError;
  @JsonKey(name: 'grogginess_level')
  int? get grogginessLevel => throw _privateConstructorUsedError;
  int? get interruptions => throw _privateConstructorUsedError;
  @JsonKey(name: 'dream_activity')
  String? get dreamActivity => throw _privateConstructorUsedError;
  @JsonKey(name: 'pre_sleep_activity')
  String? get preSleepActivity => throw _privateConstructorUsedError;
  @JsonKey(name: 'room_temperature')
  double? get roomTemperature => throw _privateConstructorUsedError;
  @JsonKey(name: 'screen_time_before')
  int? get screenTimeBefore => throw _privateConstructorUsedError;
  @JsonKey(name: 'caffeine_hours_before_bed')
  double? get caffeineHoursBeforeBed => throw _privateConstructorUsedError;
  @JsonKey(name: 'exercise_hours_before_bed')
  double? get exerciseHoursBeforeBed => throw _privateConstructorUsedError;
  @JsonKey(name: 'morning_mood')
  String? get morningMood => throw _privateConstructorUsedError;

  /// Serializes this CreateSleepLogDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateSleepLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateSleepLogDtoCopyWith<CreateSleepLogDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateSleepLogDtoCopyWith<$Res> {
  factory $CreateSleepLogDtoCopyWith(
    CreateSleepLogDto value,
    $Res Function(CreateSleepLogDto) then,
  ) = _$CreateSleepLogDtoCopyWithImpl<$Res, CreateSleepLogDto>;
  @useResult
  $Res call({
    DateTime bedtime,
    @JsonKey(name: 'wake_time') DateTime wakeTime,
    @JsonKey(name: 'sleep_quality') int sleepQuality,
    @JsonKey(name: 'sleep_latency') int? sleepLatency,
    @JsonKey(name: 'grogginess_level') int? grogginessLevel,
    int? interruptions,
    @JsonKey(name: 'dream_activity') String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') String? preSleepActivity,
    @JsonKey(name: 'room_temperature') double? roomTemperature,
    @JsonKey(name: 'screen_time_before') int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') double? exerciseHoursBeforeBed,
    @JsonKey(name: 'morning_mood') String? morningMood,
  });
}

/// @nodoc
class _$CreateSleepLogDtoCopyWithImpl<$Res, $Val extends CreateSleepLogDto>
    implements $CreateSleepLogDtoCopyWith<$Res> {
  _$CreateSleepLogDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateSleepLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bedtime = null,
    Object? wakeTime = null,
    Object? sleepQuality = null,
    Object? sleepLatency = freezed,
    Object? grogginessLevel = freezed,
    Object? interruptions = freezed,
    Object? dreamActivity = freezed,
    Object? preSleepActivity = freezed,
    Object? roomTemperature = freezed,
    Object? screenTimeBefore = freezed,
    Object? caffeineHoursBeforeBed = freezed,
    Object? exerciseHoursBeforeBed = freezed,
    Object? morningMood = freezed,
  }) {
    return _then(
      _value.copyWith(
            bedtime: null == bedtime
                ? _value.bedtime
                : bedtime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            wakeTime: null == wakeTime
                ? _value.wakeTime
                : wakeTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            sleepQuality: null == sleepQuality
                ? _value.sleepQuality
                : sleepQuality // ignore: cast_nullable_to_non_nullable
                      as int,
            sleepLatency: freezed == sleepLatency
                ? _value.sleepLatency
                : sleepLatency // ignore: cast_nullable_to_non_nullable
                      as int?,
            grogginessLevel: freezed == grogginessLevel
                ? _value.grogginessLevel
                : grogginessLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            interruptions: freezed == interruptions
                ? _value.interruptions
                : interruptions // ignore: cast_nullable_to_non_nullable
                      as int?,
            dreamActivity: freezed == dreamActivity
                ? _value.dreamActivity
                : dreamActivity // ignore: cast_nullable_to_non_nullable
                      as String?,
            preSleepActivity: freezed == preSleepActivity
                ? _value.preSleepActivity
                : preSleepActivity // ignore: cast_nullable_to_non_nullable
                      as String?,
            roomTemperature: freezed == roomTemperature
                ? _value.roomTemperature
                : roomTemperature // ignore: cast_nullable_to_non_nullable
                      as double?,
            screenTimeBefore: freezed == screenTimeBefore
                ? _value.screenTimeBefore
                : screenTimeBefore // ignore: cast_nullable_to_non_nullable
                      as int?,
            caffeineHoursBeforeBed: freezed == caffeineHoursBeforeBed
                ? _value.caffeineHoursBeforeBed
                : caffeineHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                      as double?,
            exerciseHoursBeforeBed: freezed == exerciseHoursBeforeBed
                ? _value.exerciseHoursBeforeBed
                : exerciseHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                      as double?,
            morningMood: freezed == morningMood
                ? _value.morningMood
                : morningMood // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateSleepLogDtoImplCopyWith<$Res>
    implements $CreateSleepLogDtoCopyWith<$Res> {
  factory _$$CreateSleepLogDtoImplCopyWith(
    _$CreateSleepLogDtoImpl value,
    $Res Function(_$CreateSleepLogDtoImpl) then,
  ) = __$$CreateSleepLogDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    DateTime bedtime,
    @JsonKey(name: 'wake_time') DateTime wakeTime,
    @JsonKey(name: 'sleep_quality') int sleepQuality,
    @JsonKey(name: 'sleep_latency') int? sleepLatency,
    @JsonKey(name: 'grogginess_level') int? grogginessLevel,
    int? interruptions,
    @JsonKey(name: 'dream_activity') String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') String? preSleepActivity,
    @JsonKey(name: 'room_temperature') double? roomTemperature,
    @JsonKey(name: 'screen_time_before') int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') double? exerciseHoursBeforeBed,
    @JsonKey(name: 'morning_mood') String? morningMood,
  });
}

/// @nodoc
class __$$CreateSleepLogDtoImplCopyWithImpl<$Res>
    extends _$CreateSleepLogDtoCopyWithImpl<$Res, _$CreateSleepLogDtoImpl>
    implements _$$CreateSleepLogDtoImplCopyWith<$Res> {
  __$$CreateSleepLogDtoImplCopyWithImpl(
    _$CreateSleepLogDtoImpl _value,
    $Res Function(_$CreateSleepLogDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateSleepLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bedtime = null,
    Object? wakeTime = null,
    Object? sleepQuality = null,
    Object? sleepLatency = freezed,
    Object? grogginessLevel = freezed,
    Object? interruptions = freezed,
    Object? dreamActivity = freezed,
    Object? preSleepActivity = freezed,
    Object? roomTemperature = freezed,
    Object? screenTimeBefore = freezed,
    Object? caffeineHoursBeforeBed = freezed,
    Object? exerciseHoursBeforeBed = freezed,
    Object? morningMood = freezed,
  }) {
    return _then(
      _$CreateSleepLogDtoImpl(
        bedtime: null == bedtime
            ? _value.bedtime
            : bedtime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        wakeTime: null == wakeTime
            ? _value.wakeTime
            : wakeTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        sleepQuality: null == sleepQuality
            ? _value.sleepQuality
            : sleepQuality // ignore: cast_nullable_to_non_nullable
                  as int,
        sleepLatency: freezed == sleepLatency
            ? _value.sleepLatency
            : sleepLatency // ignore: cast_nullable_to_non_nullable
                  as int?,
        grogginessLevel: freezed == grogginessLevel
            ? _value.grogginessLevel
            : grogginessLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        interruptions: freezed == interruptions
            ? _value.interruptions
            : interruptions // ignore: cast_nullable_to_non_nullable
                  as int?,
        dreamActivity: freezed == dreamActivity
            ? _value.dreamActivity
            : dreamActivity // ignore: cast_nullable_to_non_nullable
                  as String?,
        preSleepActivity: freezed == preSleepActivity
            ? _value.preSleepActivity
            : preSleepActivity // ignore: cast_nullable_to_non_nullable
                  as String?,
        roomTemperature: freezed == roomTemperature
            ? _value.roomTemperature
            : roomTemperature // ignore: cast_nullable_to_non_nullable
                  as double?,
        screenTimeBefore: freezed == screenTimeBefore
            ? _value.screenTimeBefore
            : screenTimeBefore // ignore: cast_nullable_to_non_nullable
                  as int?,
        caffeineHoursBeforeBed: freezed == caffeineHoursBeforeBed
            ? _value.caffeineHoursBeforeBed
            : caffeineHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                  as double?,
        exerciseHoursBeforeBed: freezed == exerciseHoursBeforeBed
            ? _value.exerciseHoursBeforeBed
            : exerciseHoursBeforeBed // ignore: cast_nullable_to_non_nullable
                  as double?,
        morningMood: freezed == morningMood
            ? _value.morningMood
            : morningMood // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateSleepLogDtoImpl implements _CreateSleepLogDto {
  const _$CreateSleepLogDtoImpl({
    required this.bedtime,
    @JsonKey(name: 'wake_time') required this.wakeTime,
    @JsonKey(name: 'sleep_quality') required this.sleepQuality,
    @JsonKey(name: 'sleep_latency') this.sleepLatency,
    @JsonKey(name: 'grogginess_level') this.grogginessLevel,
    this.interruptions,
    @JsonKey(name: 'dream_activity') this.dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') this.preSleepActivity,
    @JsonKey(name: 'room_temperature') this.roomTemperature,
    @JsonKey(name: 'screen_time_before') this.screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed') this.caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed') this.exerciseHoursBeforeBed,
    @JsonKey(name: 'morning_mood') this.morningMood,
  });

  factory _$CreateSleepLogDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateSleepLogDtoImplFromJson(json);

  @override
  final DateTime bedtime;
  @override
  @JsonKey(name: 'wake_time')
  final DateTime wakeTime;
  @override
  @JsonKey(name: 'sleep_quality')
  final int sleepQuality;
  @override
  @JsonKey(name: 'sleep_latency')
  final int? sleepLatency;
  @override
  @JsonKey(name: 'grogginess_level')
  final int? grogginessLevel;
  @override
  final int? interruptions;
  @override
  @JsonKey(name: 'dream_activity')
  final String? dreamActivity;
  @override
  @JsonKey(name: 'pre_sleep_activity')
  final String? preSleepActivity;
  @override
  @JsonKey(name: 'room_temperature')
  final double? roomTemperature;
  @override
  @JsonKey(name: 'screen_time_before')
  final int? screenTimeBefore;
  @override
  @JsonKey(name: 'caffeine_hours_before_bed')
  final double? caffeineHoursBeforeBed;
  @override
  @JsonKey(name: 'exercise_hours_before_bed')
  final double? exerciseHoursBeforeBed;
  @override
  @JsonKey(name: 'morning_mood')
  final String? morningMood;

  @override
  String toString() {
    return 'CreateSleepLogDto(bedtime: $bedtime, wakeTime: $wakeTime, sleepQuality: $sleepQuality, sleepLatency: $sleepLatency, grogginessLevel: $grogginessLevel, interruptions: $interruptions, dreamActivity: $dreamActivity, preSleepActivity: $preSleepActivity, roomTemperature: $roomTemperature, screenTimeBefore: $screenTimeBefore, caffeineHoursBeforeBed: $caffeineHoursBeforeBed, exerciseHoursBeforeBed: $exerciseHoursBeforeBed, morningMood: $morningMood)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateSleepLogDtoImpl &&
            (identical(other.bedtime, bedtime) || other.bedtime == bedtime) &&
            (identical(other.wakeTime, wakeTime) ||
                other.wakeTime == wakeTime) &&
            (identical(other.sleepQuality, sleepQuality) ||
                other.sleepQuality == sleepQuality) &&
            (identical(other.sleepLatency, sleepLatency) ||
                other.sleepLatency == sleepLatency) &&
            (identical(other.grogginessLevel, grogginessLevel) ||
                other.grogginessLevel == grogginessLevel) &&
            (identical(other.interruptions, interruptions) ||
                other.interruptions == interruptions) &&
            (identical(other.dreamActivity, dreamActivity) ||
                other.dreamActivity == dreamActivity) &&
            (identical(other.preSleepActivity, preSleepActivity) ||
                other.preSleepActivity == preSleepActivity) &&
            (identical(other.roomTemperature, roomTemperature) ||
                other.roomTemperature == roomTemperature) &&
            (identical(other.screenTimeBefore, screenTimeBefore) ||
                other.screenTimeBefore == screenTimeBefore) &&
            (identical(other.caffeineHoursBeforeBed, caffeineHoursBeforeBed) ||
                other.caffeineHoursBeforeBed == caffeineHoursBeforeBed) &&
            (identical(other.exerciseHoursBeforeBed, exerciseHoursBeforeBed) ||
                other.exerciseHoursBeforeBed == exerciseHoursBeforeBed) &&
            (identical(other.morningMood, morningMood) ||
                other.morningMood == morningMood));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    bedtime,
    wakeTime,
    sleepQuality,
    sleepLatency,
    grogginessLevel,
    interruptions,
    dreamActivity,
    preSleepActivity,
    roomTemperature,
    screenTimeBefore,
    caffeineHoursBeforeBed,
    exerciseHoursBeforeBed,
    morningMood,
  );

  /// Create a copy of CreateSleepLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateSleepLogDtoImplCopyWith<_$CreateSleepLogDtoImpl> get copyWith =>
      __$$CreateSleepLogDtoImplCopyWithImpl<_$CreateSleepLogDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateSleepLogDtoImplToJson(this);
  }
}

abstract class _CreateSleepLogDto implements CreateSleepLogDto {
  const factory _CreateSleepLogDto({
    required final DateTime bedtime,
    @JsonKey(name: 'wake_time') required final DateTime wakeTime,
    @JsonKey(name: 'sleep_quality') required final int sleepQuality,
    @JsonKey(name: 'sleep_latency') final int? sleepLatency,
    @JsonKey(name: 'grogginess_level') final int? grogginessLevel,
    final int? interruptions,
    @JsonKey(name: 'dream_activity') final String? dreamActivity,
    @JsonKey(name: 'pre_sleep_activity') final String? preSleepActivity,
    @JsonKey(name: 'room_temperature') final double? roomTemperature,
    @JsonKey(name: 'screen_time_before') final int? screenTimeBefore,
    @JsonKey(name: 'caffeine_hours_before_bed')
    final double? caffeineHoursBeforeBed,
    @JsonKey(name: 'exercise_hours_before_bed')
    final double? exerciseHoursBeforeBed,
    @JsonKey(name: 'morning_mood') final String? morningMood,
  }) = _$CreateSleepLogDtoImpl;

  factory _CreateSleepLogDto.fromJson(Map<String, dynamic> json) =
      _$CreateSleepLogDtoImpl.fromJson;

  @override
  DateTime get bedtime;
  @override
  @JsonKey(name: 'wake_time')
  DateTime get wakeTime;
  @override
  @JsonKey(name: 'sleep_quality')
  int get sleepQuality;
  @override
  @JsonKey(name: 'sleep_latency')
  int? get sleepLatency;
  @override
  @JsonKey(name: 'grogginess_level')
  int? get grogginessLevel;
  @override
  int? get interruptions;
  @override
  @JsonKey(name: 'dream_activity')
  String? get dreamActivity;
  @override
  @JsonKey(name: 'pre_sleep_activity')
  String? get preSleepActivity;
  @override
  @JsonKey(name: 'room_temperature')
  double? get roomTemperature;
  @override
  @JsonKey(name: 'screen_time_before')
  int? get screenTimeBefore;
  @override
  @JsonKey(name: 'caffeine_hours_before_bed')
  double? get caffeineHoursBeforeBed;
  @override
  @JsonKey(name: 'exercise_hours_before_bed')
  double? get exerciseHoursBeforeBed;
  @override
  @JsonKey(name: 'morning_mood')
  String? get morningMood;

  /// Create a copy of CreateSleepLogDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateSleepLogDtoImplCopyWith<_$CreateSleepLogDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
