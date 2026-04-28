// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'water_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WaterLogModel _$WaterLogModelFromJson(Map<String, dynamic> json) {
  return _WaterLogModel.fromJson(json);
}

/// @nodoc
mixin _$WaterLogModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_id')
  String get habitId => throw _privateConstructorUsedError; // Hydration data
  @JsonKey(name: 'intake_volume')
  int get intakeVolume => throw _privateConstructorUsedError; // ml - CRUCIAL
  DateTime get timestamp =>
      throw _privateConstructorUsedError; // Dehydration indicators
  @JsonKey(name: 'urine_color')
  int? get urineColor => throw _privateConstructorUsedError; // 1-8 (Armstrong Scale) - Gold Standard
  @JsonKey(name: 'thirst_intensity')
  int? get thirstIntensity => throw _privateConstructorUsedError; // 1-5
  // Physiological tracking
  @JsonKey(name: 'caffeine_intake')
  int? get caffeineIntake => throw _privateConstructorUsedError; // mg (diuretic - must subtract)
  @JsonKey(name: 'environment_temp')
  double? get environmentTemp => throw _privateConstructorUsedError; // °C (affects requirement)
  @JsonKey(name: 'exercise_minutes')
  int? get exerciseMinutes => throw _privateConstructorUsedError; // Increases need
  // Cognitive impact (CRUCIAL for AI)
  @JsonKey(name: 'cognitive_fog')
  bool? get cognitiveFog => throw _privateConstructorUsedError; // Struggling to find words?
  @JsonKey(name: 'energy_level')
  int? get energyLevel => throw _privateConstructorUsedError; // 1-10
  bool? get headache => throw _privateConstructorUsedError; // Context
  @JsonKey(name: 'activity_level')
  String? get activityLevel => throw _privateConstructorUsedError; // sedentary, active, intense
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WaterLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WaterLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WaterLogModelCopyWith<WaterLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WaterLogModelCopyWith<$Res> {
  factory $WaterLogModelCopyWith(
    WaterLogModel value,
    $Res Function(WaterLogModel) then,
  ) = _$WaterLogModelCopyWithImpl<$Res, WaterLogModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'intake_volume') int intakeVolume,
    DateTime timestamp,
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
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$WaterLogModelCopyWithImpl<$Res, $Val extends WaterLogModel>
    implements $WaterLogModelCopyWith<$Res> {
  _$WaterLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WaterLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? intakeVolume = null,
    Object? timestamp = null,
    Object? urineColor = freezed,
    Object? thirstIntensity = freezed,
    Object? caffeineIntake = freezed,
    Object? environmentTemp = freezed,
    Object? exerciseMinutes = freezed,
    Object? cognitiveFog = freezed,
    Object? energyLevel = freezed,
    Object? headache = freezed,
    Object? activityLevel = freezed,
    Object? location = freezed,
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
            intakeVolume: null == intakeVolume
                ? _value.intakeVolume
                : intakeVolume // ignore: cast_nullable_to_non_nullable
                      as int,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            urineColor: freezed == urineColor
                ? _value.urineColor
                : urineColor // ignore: cast_nullable_to_non_nullable
                      as int?,
            thirstIntensity: freezed == thirstIntensity
                ? _value.thirstIntensity
                : thirstIntensity // ignore: cast_nullable_to_non_nullable
                      as int?,
            caffeineIntake: freezed == caffeineIntake
                ? _value.caffeineIntake
                : caffeineIntake // ignore: cast_nullable_to_non_nullable
                      as int?,
            environmentTemp: freezed == environmentTemp
                ? _value.environmentTemp
                : environmentTemp // ignore: cast_nullable_to_non_nullable
                      as double?,
            exerciseMinutes: freezed == exerciseMinutes
                ? _value.exerciseMinutes
                : exerciseMinutes // ignore: cast_nullable_to_non_nullable
                      as int?,
            cognitiveFog: freezed == cognitiveFog
                ? _value.cognitiveFog
                : cognitiveFog // ignore: cast_nullable_to_non_nullable
                      as bool?,
            energyLevel: freezed == energyLevel
                ? _value.energyLevel
                : energyLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            headache: freezed == headache
                ? _value.headache
                : headache // ignore: cast_nullable_to_non_nullable
                      as bool?,
            activityLevel: freezed == activityLevel
                ? _value.activityLevel
                : activityLevel // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WaterLogModelImplCopyWith<$Res>
    implements $WaterLogModelCopyWith<$Res> {
  factory _$$WaterLogModelImplCopyWith(
    _$WaterLogModelImpl value,
    $Res Function(_$WaterLogModelImpl) then,
  ) = __$$WaterLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'intake_volume') int intakeVolume,
    DateTime timestamp,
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
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$WaterLogModelImplCopyWithImpl<$Res>
    extends _$WaterLogModelCopyWithImpl<$Res, _$WaterLogModelImpl>
    implements _$$WaterLogModelImplCopyWith<$Res> {
  __$$WaterLogModelImplCopyWithImpl(
    _$WaterLogModelImpl _value,
    $Res Function(_$WaterLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WaterLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? intakeVolume = null,
    Object? timestamp = null,
    Object? urineColor = freezed,
    Object? thirstIntensity = freezed,
    Object? caffeineIntake = freezed,
    Object? environmentTemp = freezed,
    Object? exerciseMinutes = freezed,
    Object? cognitiveFog = freezed,
    Object? energyLevel = freezed,
    Object? headache = freezed,
    Object? activityLevel = freezed,
    Object? location = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$WaterLogModelImpl(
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
        intakeVolume: null == intakeVolume
            ? _value.intakeVolume
            : intakeVolume // ignore: cast_nullable_to_non_nullable
                  as int,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        urineColor: freezed == urineColor
            ? _value.urineColor
            : urineColor // ignore: cast_nullable_to_non_nullable
                  as int?,
        thirstIntensity: freezed == thirstIntensity
            ? _value.thirstIntensity
            : thirstIntensity // ignore: cast_nullable_to_non_nullable
                  as int?,
        caffeineIntake: freezed == caffeineIntake
            ? _value.caffeineIntake
            : caffeineIntake // ignore: cast_nullable_to_non_nullable
                  as int?,
        environmentTemp: freezed == environmentTemp
            ? _value.environmentTemp
            : environmentTemp // ignore: cast_nullable_to_non_nullable
                  as double?,
        exerciseMinutes: freezed == exerciseMinutes
            ? _value.exerciseMinutes
            : exerciseMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        cognitiveFog: freezed == cognitiveFog
            ? _value.cognitiveFog
            : cognitiveFog // ignore: cast_nullable_to_non_nullable
                  as bool?,
        energyLevel: freezed == energyLevel
            ? _value.energyLevel
            : energyLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        headache: freezed == headache
            ? _value.headache
            : headache // ignore: cast_nullable_to_non_nullable
                  as bool?,
        activityLevel: freezed == activityLevel
            ? _value.activityLevel
            : activityLevel // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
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
class _$WaterLogModelImpl implements _WaterLogModel {
  const _$WaterLogModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_id') required this.habitId,
    @JsonKey(name: 'intake_volume') required this.intakeVolume,
    required this.timestamp,
    @JsonKey(name: 'urine_color') this.urineColor,
    @JsonKey(name: 'thirst_intensity') this.thirstIntensity,
    @JsonKey(name: 'caffeine_intake') this.caffeineIntake,
    @JsonKey(name: 'environment_temp') this.environmentTemp,
    @JsonKey(name: 'exercise_minutes') this.exerciseMinutes,
    @JsonKey(name: 'cognitive_fog') this.cognitiveFog,
    @JsonKey(name: 'energy_level') this.energyLevel,
    this.headache,
    @JsonKey(name: 'activity_level') this.activityLevel,
    this.location,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$WaterLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WaterLogModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'habit_id')
  final String habitId;
  // Hydration data
  @override
  @JsonKey(name: 'intake_volume')
  final int intakeVolume;
  // ml - CRUCIAL
  @override
  final DateTime timestamp;
  // Dehydration indicators
  @override
  @JsonKey(name: 'urine_color')
  final int? urineColor;
  // 1-8 (Armstrong Scale) - Gold Standard
  @override
  @JsonKey(name: 'thirst_intensity')
  final int? thirstIntensity;
  // 1-5
  // Physiological tracking
  @override
  @JsonKey(name: 'caffeine_intake')
  final int? caffeineIntake;
  // mg (diuretic - must subtract)
  @override
  @JsonKey(name: 'environment_temp')
  final double? environmentTemp;
  // °C (affects requirement)
  @override
  @JsonKey(name: 'exercise_minutes')
  final int? exerciseMinutes;
  // Increases need
  // Cognitive impact (CRUCIAL for AI)
  @override
  @JsonKey(name: 'cognitive_fog')
  final bool? cognitiveFog;
  // Struggling to find words?
  @override
  @JsonKey(name: 'energy_level')
  final int? energyLevel;
  // 1-10
  @override
  final bool? headache;
  // Context
  @override
  @JsonKey(name: 'activity_level')
  final String? activityLevel;
  // sedentary, active, intense
  @override
  final String? location;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'WaterLogModel(id: $id, userId: $userId, habitId: $habitId, intakeVolume: $intakeVolume, timestamp: $timestamp, urineColor: $urineColor, thirstIntensity: $thirstIntensity, caffeineIntake: $caffeineIntake, environmentTemp: $environmentTemp, exerciseMinutes: $exerciseMinutes, cognitiveFog: $cognitiveFog, energyLevel: $energyLevel, headache: $headache, activityLevel: $activityLevel, location: $location, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WaterLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.intakeVolume, intakeVolume) ||
                other.intakeVolume == intakeVolume) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.urineColor, urineColor) ||
                other.urineColor == urineColor) &&
            (identical(other.thirstIntensity, thirstIntensity) ||
                other.thirstIntensity == thirstIntensity) &&
            (identical(other.caffeineIntake, caffeineIntake) ||
                other.caffeineIntake == caffeineIntake) &&
            (identical(other.environmentTemp, environmentTemp) ||
                other.environmentTemp == environmentTemp) &&
            (identical(other.exerciseMinutes, exerciseMinutes) ||
                other.exerciseMinutes == exerciseMinutes) &&
            (identical(other.cognitiveFog, cognitiveFog) ||
                other.cognitiveFog == cognitiveFog) &&
            (identical(other.energyLevel, energyLevel) ||
                other.energyLevel == energyLevel) &&
            (identical(other.headache, headache) ||
                other.headache == headache) &&
            (identical(other.activityLevel, activityLevel) ||
                other.activityLevel == activityLevel) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    habitId,
    intakeVolume,
    timestamp,
    urineColor,
    thirstIntensity,
    caffeineIntake,
    environmentTemp,
    exerciseMinutes,
    cognitiveFog,
    energyLevel,
    headache,
    activityLevel,
    location,
    createdAt,
  );

  /// Create a copy of WaterLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WaterLogModelImplCopyWith<_$WaterLogModelImpl> get copyWith =>
      __$$WaterLogModelImplCopyWithImpl<_$WaterLogModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WaterLogModelImplToJson(this);
  }
}

abstract class _WaterLogModel implements WaterLogModel {
  const factory _WaterLogModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_id') required final String habitId,
    @JsonKey(name: 'intake_volume') required final int intakeVolume,
    required final DateTime timestamp,
    @JsonKey(name: 'urine_color') final int? urineColor,
    @JsonKey(name: 'thirst_intensity') final int? thirstIntensity,
    @JsonKey(name: 'caffeine_intake') final int? caffeineIntake,
    @JsonKey(name: 'environment_temp') final double? environmentTemp,
    @JsonKey(name: 'exercise_minutes') final int? exerciseMinutes,
    @JsonKey(name: 'cognitive_fog') final bool? cognitiveFog,
    @JsonKey(name: 'energy_level') final int? energyLevel,
    final bool? headache,
    @JsonKey(name: 'activity_level') final String? activityLevel,
    final String? location,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$WaterLogModelImpl;

  factory _WaterLogModel.fromJson(Map<String, dynamic> json) =
      _$WaterLogModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'habit_id')
  String get habitId; // Hydration data
  @override
  @JsonKey(name: 'intake_volume')
  int get intakeVolume; // ml - CRUCIAL
  @override
  DateTime get timestamp; // Dehydration indicators
  @override
  @JsonKey(name: 'urine_color')
  int? get urineColor; // 1-8 (Armstrong Scale) - Gold Standard
  @override
  @JsonKey(name: 'thirst_intensity')
  int? get thirstIntensity; // 1-5
  // Physiological tracking
  @override
  @JsonKey(name: 'caffeine_intake')
  int? get caffeineIntake; // mg (diuretic - must subtract)
  @override
  @JsonKey(name: 'environment_temp')
  double? get environmentTemp; // °C (affects requirement)
  @override
  @JsonKey(name: 'exercise_minutes')
  int? get exerciseMinutes; // Increases need
  // Cognitive impact (CRUCIAL for AI)
  @override
  @JsonKey(name: 'cognitive_fog')
  bool? get cognitiveFog; // Struggling to find words?
  @override
  @JsonKey(name: 'energy_level')
  int? get energyLevel; // 1-10
  @override
  bool? get headache; // Context
  @override
  @JsonKey(name: 'activity_level')
  String? get activityLevel; // sedentary, active, intense
  @override
  String? get location;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of WaterLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WaterLogModelImplCopyWith<_$WaterLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateWaterLogDto _$CreateWaterLogDtoFromJson(Map<String, dynamic> json) {
  return _CreateWaterLogDto.fromJson(json);
}

/// @nodoc
mixin _$CreateWaterLogDto {
  @JsonKey(name: 'intake_volume')
  int get intakeVolume => throw _privateConstructorUsedError;
  @JsonKey(name: 'urine_color')
  int? get urineColor => throw _privateConstructorUsedError;
  @JsonKey(name: 'thirst_intensity')
  int? get thirstIntensity => throw _privateConstructorUsedError;
  @JsonKey(name: 'caffeine_intake')
  int? get caffeineIntake => throw _privateConstructorUsedError;
  @JsonKey(name: 'environment_temp')
  double? get environmentTemp => throw _privateConstructorUsedError;
  @JsonKey(name: 'exercise_minutes')
  int? get exerciseMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'cognitive_fog')
  bool? get cognitiveFog => throw _privateConstructorUsedError;
  @JsonKey(name: 'energy_level')
  int? get energyLevel => throw _privateConstructorUsedError;
  bool? get headache => throw _privateConstructorUsedError;
  @JsonKey(name: 'activity_level')
  String? get activityLevel => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;

  /// Serializes this CreateWaterLogDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateWaterLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateWaterLogDtoCopyWith<CreateWaterLogDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateWaterLogDtoCopyWith<$Res> {
  factory $CreateWaterLogDtoCopyWith(
    CreateWaterLogDto value,
    $Res Function(CreateWaterLogDto) then,
  ) = _$CreateWaterLogDtoCopyWithImpl<$Res, CreateWaterLogDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'intake_volume') int intakeVolume,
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
  });
}

/// @nodoc
class _$CreateWaterLogDtoCopyWithImpl<$Res, $Val extends CreateWaterLogDto>
    implements $CreateWaterLogDtoCopyWith<$Res> {
  _$CreateWaterLogDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateWaterLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intakeVolume = null,
    Object? urineColor = freezed,
    Object? thirstIntensity = freezed,
    Object? caffeineIntake = freezed,
    Object? environmentTemp = freezed,
    Object? exerciseMinutes = freezed,
    Object? cognitiveFog = freezed,
    Object? energyLevel = freezed,
    Object? headache = freezed,
    Object? activityLevel = freezed,
    Object? location = freezed,
  }) {
    return _then(
      _value.copyWith(
            intakeVolume: null == intakeVolume
                ? _value.intakeVolume
                : intakeVolume // ignore: cast_nullable_to_non_nullable
                      as int,
            urineColor: freezed == urineColor
                ? _value.urineColor
                : urineColor // ignore: cast_nullable_to_non_nullable
                      as int?,
            thirstIntensity: freezed == thirstIntensity
                ? _value.thirstIntensity
                : thirstIntensity // ignore: cast_nullable_to_non_nullable
                      as int?,
            caffeineIntake: freezed == caffeineIntake
                ? _value.caffeineIntake
                : caffeineIntake // ignore: cast_nullable_to_non_nullable
                      as int?,
            environmentTemp: freezed == environmentTemp
                ? _value.environmentTemp
                : environmentTemp // ignore: cast_nullable_to_non_nullable
                      as double?,
            exerciseMinutes: freezed == exerciseMinutes
                ? _value.exerciseMinutes
                : exerciseMinutes // ignore: cast_nullable_to_non_nullable
                      as int?,
            cognitiveFog: freezed == cognitiveFog
                ? _value.cognitiveFog
                : cognitiveFog // ignore: cast_nullable_to_non_nullable
                      as bool?,
            energyLevel: freezed == energyLevel
                ? _value.energyLevel
                : energyLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            headache: freezed == headache
                ? _value.headache
                : headache // ignore: cast_nullable_to_non_nullable
                      as bool?,
            activityLevel: freezed == activityLevel
                ? _value.activityLevel
                : activityLevel // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateWaterLogDtoImplCopyWith<$Res>
    implements $CreateWaterLogDtoCopyWith<$Res> {
  factory _$$CreateWaterLogDtoImplCopyWith(
    _$CreateWaterLogDtoImpl value,
    $Res Function(_$CreateWaterLogDtoImpl) then,
  ) = __$$CreateWaterLogDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'intake_volume') int intakeVolume,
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
  });
}

/// @nodoc
class __$$CreateWaterLogDtoImplCopyWithImpl<$Res>
    extends _$CreateWaterLogDtoCopyWithImpl<$Res, _$CreateWaterLogDtoImpl>
    implements _$$CreateWaterLogDtoImplCopyWith<$Res> {
  __$$CreateWaterLogDtoImplCopyWithImpl(
    _$CreateWaterLogDtoImpl _value,
    $Res Function(_$CreateWaterLogDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateWaterLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intakeVolume = null,
    Object? urineColor = freezed,
    Object? thirstIntensity = freezed,
    Object? caffeineIntake = freezed,
    Object? environmentTemp = freezed,
    Object? exerciseMinutes = freezed,
    Object? cognitiveFog = freezed,
    Object? energyLevel = freezed,
    Object? headache = freezed,
    Object? activityLevel = freezed,
    Object? location = freezed,
  }) {
    return _then(
      _$CreateWaterLogDtoImpl(
        intakeVolume: null == intakeVolume
            ? _value.intakeVolume
            : intakeVolume // ignore: cast_nullable_to_non_nullable
                  as int,
        urineColor: freezed == urineColor
            ? _value.urineColor
            : urineColor // ignore: cast_nullable_to_non_nullable
                  as int?,
        thirstIntensity: freezed == thirstIntensity
            ? _value.thirstIntensity
            : thirstIntensity // ignore: cast_nullable_to_non_nullable
                  as int?,
        caffeineIntake: freezed == caffeineIntake
            ? _value.caffeineIntake
            : caffeineIntake // ignore: cast_nullable_to_non_nullable
                  as int?,
        environmentTemp: freezed == environmentTemp
            ? _value.environmentTemp
            : environmentTemp // ignore: cast_nullable_to_non_nullable
                  as double?,
        exerciseMinutes: freezed == exerciseMinutes
            ? _value.exerciseMinutes
            : exerciseMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        cognitiveFog: freezed == cognitiveFog
            ? _value.cognitiveFog
            : cognitiveFog // ignore: cast_nullable_to_non_nullable
                  as bool?,
        energyLevel: freezed == energyLevel
            ? _value.energyLevel
            : energyLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        headache: freezed == headache
            ? _value.headache
            : headache // ignore: cast_nullable_to_non_nullable
                  as bool?,
        activityLevel: freezed == activityLevel
            ? _value.activityLevel
            : activityLevel // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateWaterLogDtoImpl implements _CreateWaterLogDto {
  const _$CreateWaterLogDtoImpl({
    @JsonKey(name: 'intake_volume') required this.intakeVolume,
    @JsonKey(name: 'urine_color') this.urineColor,
    @JsonKey(name: 'thirst_intensity') this.thirstIntensity,
    @JsonKey(name: 'caffeine_intake') this.caffeineIntake,
    @JsonKey(name: 'environment_temp') this.environmentTemp,
    @JsonKey(name: 'exercise_minutes') this.exerciseMinutes,
    @JsonKey(name: 'cognitive_fog') this.cognitiveFog,
    @JsonKey(name: 'energy_level') this.energyLevel,
    this.headache,
    @JsonKey(name: 'activity_level') this.activityLevel,
    this.location,
  });

  factory _$CreateWaterLogDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateWaterLogDtoImplFromJson(json);

  @override
  @JsonKey(name: 'intake_volume')
  final int intakeVolume;
  @override
  @JsonKey(name: 'urine_color')
  final int? urineColor;
  @override
  @JsonKey(name: 'thirst_intensity')
  final int? thirstIntensity;
  @override
  @JsonKey(name: 'caffeine_intake')
  final int? caffeineIntake;
  @override
  @JsonKey(name: 'environment_temp')
  final double? environmentTemp;
  @override
  @JsonKey(name: 'exercise_minutes')
  final int? exerciseMinutes;
  @override
  @JsonKey(name: 'cognitive_fog')
  final bool? cognitiveFog;
  @override
  @JsonKey(name: 'energy_level')
  final int? energyLevel;
  @override
  final bool? headache;
  @override
  @JsonKey(name: 'activity_level')
  final String? activityLevel;
  @override
  final String? location;

  @override
  String toString() {
    return 'CreateWaterLogDto(intakeVolume: $intakeVolume, urineColor: $urineColor, thirstIntensity: $thirstIntensity, caffeineIntake: $caffeineIntake, environmentTemp: $environmentTemp, exerciseMinutes: $exerciseMinutes, cognitiveFog: $cognitiveFog, energyLevel: $energyLevel, headache: $headache, activityLevel: $activityLevel, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateWaterLogDtoImpl &&
            (identical(other.intakeVolume, intakeVolume) ||
                other.intakeVolume == intakeVolume) &&
            (identical(other.urineColor, urineColor) ||
                other.urineColor == urineColor) &&
            (identical(other.thirstIntensity, thirstIntensity) ||
                other.thirstIntensity == thirstIntensity) &&
            (identical(other.caffeineIntake, caffeineIntake) ||
                other.caffeineIntake == caffeineIntake) &&
            (identical(other.environmentTemp, environmentTemp) ||
                other.environmentTemp == environmentTemp) &&
            (identical(other.exerciseMinutes, exerciseMinutes) ||
                other.exerciseMinutes == exerciseMinutes) &&
            (identical(other.cognitiveFog, cognitiveFog) ||
                other.cognitiveFog == cognitiveFog) &&
            (identical(other.energyLevel, energyLevel) ||
                other.energyLevel == energyLevel) &&
            (identical(other.headache, headache) ||
                other.headache == headache) &&
            (identical(other.activityLevel, activityLevel) ||
                other.activityLevel == activityLevel) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    intakeVolume,
    urineColor,
    thirstIntensity,
    caffeineIntake,
    environmentTemp,
    exerciseMinutes,
    cognitiveFog,
    energyLevel,
    headache,
    activityLevel,
    location,
  );

  /// Create a copy of CreateWaterLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateWaterLogDtoImplCopyWith<_$CreateWaterLogDtoImpl> get copyWith =>
      __$$CreateWaterLogDtoImplCopyWithImpl<_$CreateWaterLogDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateWaterLogDtoImplToJson(this);
  }
}

abstract class _CreateWaterLogDto implements CreateWaterLogDto {
  const factory _CreateWaterLogDto({
    @JsonKey(name: 'intake_volume') required final int intakeVolume,
    @JsonKey(name: 'urine_color') final int? urineColor,
    @JsonKey(name: 'thirst_intensity') final int? thirstIntensity,
    @JsonKey(name: 'caffeine_intake') final int? caffeineIntake,
    @JsonKey(name: 'environment_temp') final double? environmentTemp,
    @JsonKey(name: 'exercise_minutes') final int? exerciseMinutes,
    @JsonKey(name: 'cognitive_fog') final bool? cognitiveFog,
    @JsonKey(name: 'energy_level') final int? energyLevel,
    final bool? headache,
    @JsonKey(name: 'activity_level') final String? activityLevel,
    final String? location,
  }) = _$CreateWaterLogDtoImpl;

  factory _CreateWaterLogDto.fromJson(Map<String, dynamic> json) =
      _$CreateWaterLogDtoImpl.fromJson;

  @override
  @JsonKey(name: 'intake_volume')
  int get intakeVolume;
  @override
  @JsonKey(name: 'urine_color')
  int? get urineColor;
  @override
  @JsonKey(name: 'thirst_intensity')
  int? get thirstIntensity;
  @override
  @JsonKey(name: 'caffeine_intake')
  int? get caffeineIntake;
  @override
  @JsonKey(name: 'environment_temp')
  double? get environmentTemp;
  @override
  @JsonKey(name: 'exercise_minutes')
  int? get exerciseMinutes;
  @override
  @JsonKey(name: 'cognitive_fog')
  bool? get cognitiveFog;
  @override
  @JsonKey(name: 'energy_level')
  int? get energyLevel;
  @override
  bool? get headache;
  @override
  @JsonKey(name: 'activity_level')
  String? get activityLevel;
  @override
  String? get location;

  /// Create a copy of CreateWaterLogDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateWaterLogDtoImplCopyWith<_$CreateWaterLogDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
