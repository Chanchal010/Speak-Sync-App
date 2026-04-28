// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HabitConfigModel _$HabitConfigModelFromJson(Map<String, dynamic> json) {
  return _HabitConfigModel.fromJson(json);
}

/// @nodoc
mixin _$HabitConfigModel {
  // Food-specific
  @JsonKey(name: 'target_meals')
  int? get targetMeals => throw _privateConstructorUsedError;
  @JsonKey(name: 'track_macros')
  bool? get trackMacros => throw _privateConstructorUsedError; // Exercise-specific
  @JsonKey(name: 'target_workouts')
  int? get targetWorkouts => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_types')
  List<String>? get preferredTypes => throw _privateConstructorUsedError; // Financial-specific
  @JsonKey(name: 'monthly_budget')
  double? get monthlyBudget => throw _privateConstructorUsedError;
  @JsonKey(name: 'savings_goal')
  double? get savingsGoal => throw _privateConstructorUsedError; // Sleep-specific
  @JsonKey(name: 'target_sleep_hours')
  double? get targetSleepHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'ideal_bedtime')
  String? get idealBedtime => throw _privateConstructorUsedError; // Study-specific
  @JsonKey(name: 'target_hours')
  int? get targetHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'focus_goal')
  int? get focusGoal => throw _privateConstructorUsedError; // Water-specific
  @JsonKey(name: 'target_intake')
  int? get targetIntake => throw _privateConstructorUsedError; // ml
  @JsonKey(name: 'body_weight')
  double? get bodyWeight => throw _privateConstructorUsedError;

  /// Serializes this HabitConfigModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HabitConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HabitConfigModelCopyWith<HabitConfigModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HabitConfigModelCopyWith<$Res> {
  factory $HabitConfigModelCopyWith(
    HabitConfigModel value,
    $Res Function(HabitConfigModel) then,
  ) = _$HabitConfigModelCopyWithImpl<$Res, HabitConfigModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'target_meals') int? targetMeals,
    @JsonKey(name: 'track_macros') bool? trackMacros,
    @JsonKey(name: 'target_workouts') int? targetWorkouts,
    @JsonKey(name: 'preferred_types') List<String>? preferredTypes,
    @JsonKey(name: 'monthly_budget') double? monthlyBudget,
    @JsonKey(name: 'savings_goal') double? savingsGoal,
    @JsonKey(name: 'target_sleep_hours') double? targetSleepHours,
    @JsonKey(name: 'ideal_bedtime') String? idealBedtime,
    @JsonKey(name: 'target_hours') int? targetHours,
    @JsonKey(name: 'focus_goal') int? focusGoal,
    @JsonKey(name: 'target_intake') int? targetIntake,
    @JsonKey(name: 'body_weight') double? bodyWeight,
  });
}

/// @nodoc
class _$HabitConfigModelCopyWithImpl<$Res, $Val extends HabitConfigModel>
    implements $HabitConfigModelCopyWith<$Res> {
  _$HabitConfigModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HabitConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetMeals = freezed,
    Object? trackMacros = freezed,
    Object? targetWorkouts = freezed,
    Object? preferredTypes = freezed,
    Object? monthlyBudget = freezed,
    Object? savingsGoal = freezed,
    Object? targetSleepHours = freezed,
    Object? idealBedtime = freezed,
    Object? targetHours = freezed,
    Object? focusGoal = freezed,
    Object? targetIntake = freezed,
    Object? bodyWeight = freezed,
  }) {
    return _then(
      _value.copyWith(
            targetMeals: freezed == targetMeals
                ? _value.targetMeals
                : targetMeals // ignore: cast_nullable_to_non_nullable
                      as int?,
            trackMacros: freezed == trackMacros
                ? _value.trackMacros
                : trackMacros // ignore: cast_nullable_to_non_nullable
                      as bool?,
            targetWorkouts: freezed == targetWorkouts
                ? _value.targetWorkouts
                : targetWorkouts // ignore: cast_nullable_to_non_nullable
                      as int?,
            preferredTypes: freezed == preferredTypes
                ? _value.preferredTypes
                : preferredTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            monthlyBudget: freezed == monthlyBudget
                ? _value.monthlyBudget
                : monthlyBudget // ignore: cast_nullable_to_non_nullable
                      as double?,
            savingsGoal: freezed == savingsGoal
                ? _value.savingsGoal
                : savingsGoal // ignore: cast_nullable_to_non_nullable
                      as double?,
            targetSleepHours: freezed == targetSleepHours
                ? _value.targetSleepHours
                : targetSleepHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            idealBedtime: freezed == idealBedtime
                ? _value.idealBedtime
                : idealBedtime // ignore: cast_nullable_to_non_nullable
                      as String?,
            targetHours: freezed == targetHours
                ? _value.targetHours
                : targetHours // ignore: cast_nullable_to_non_nullable
                      as int?,
            focusGoal: freezed == focusGoal
                ? _value.focusGoal
                : focusGoal // ignore: cast_nullable_to_non_nullable
                      as int?,
            targetIntake: freezed == targetIntake
                ? _value.targetIntake
                : targetIntake // ignore: cast_nullable_to_non_nullable
                      as int?,
            bodyWeight: freezed == bodyWeight
                ? _value.bodyWeight
                : bodyWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HabitConfigModelImplCopyWith<$Res>
    implements $HabitConfigModelCopyWith<$Res> {
  factory _$$HabitConfigModelImplCopyWith(
    _$HabitConfigModelImpl value,
    $Res Function(_$HabitConfigModelImpl) then,
  ) = __$$HabitConfigModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'target_meals') int? targetMeals,
    @JsonKey(name: 'track_macros') bool? trackMacros,
    @JsonKey(name: 'target_workouts') int? targetWorkouts,
    @JsonKey(name: 'preferred_types') List<String>? preferredTypes,
    @JsonKey(name: 'monthly_budget') double? monthlyBudget,
    @JsonKey(name: 'savings_goal') double? savingsGoal,
    @JsonKey(name: 'target_sleep_hours') double? targetSleepHours,
    @JsonKey(name: 'ideal_bedtime') String? idealBedtime,
    @JsonKey(name: 'target_hours') int? targetHours,
    @JsonKey(name: 'focus_goal') int? focusGoal,
    @JsonKey(name: 'target_intake') int? targetIntake,
    @JsonKey(name: 'body_weight') double? bodyWeight,
  });
}

/// @nodoc
class __$$HabitConfigModelImplCopyWithImpl<$Res>
    extends _$HabitConfigModelCopyWithImpl<$Res, _$HabitConfigModelImpl>
    implements _$$HabitConfigModelImplCopyWith<$Res> {
  __$$HabitConfigModelImplCopyWithImpl(
    _$HabitConfigModelImpl _value,
    $Res Function(_$HabitConfigModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HabitConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetMeals = freezed,
    Object? trackMacros = freezed,
    Object? targetWorkouts = freezed,
    Object? preferredTypes = freezed,
    Object? monthlyBudget = freezed,
    Object? savingsGoal = freezed,
    Object? targetSleepHours = freezed,
    Object? idealBedtime = freezed,
    Object? targetHours = freezed,
    Object? focusGoal = freezed,
    Object? targetIntake = freezed,
    Object? bodyWeight = freezed,
  }) {
    return _then(
      _$HabitConfigModelImpl(
        targetMeals: freezed == targetMeals
            ? _value.targetMeals
            : targetMeals // ignore: cast_nullable_to_non_nullable
                  as int?,
        trackMacros: freezed == trackMacros
            ? _value.trackMacros
            : trackMacros // ignore: cast_nullable_to_non_nullable
                  as bool?,
        targetWorkouts: freezed == targetWorkouts
            ? _value.targetWorkouts
            : targetWorkouts // ignore: cast_nullable_to_non_nullable
                  as int?,
        preferredTypes: freezed == preferredTypes
            ? _value._preferredTypes
            : preferredTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        monthlyBudget: freezed == monthlyBudget
            ? _value.monthlyBudget
            : monthlyBudget // ignore: cast_nullable_to_non_nullable
                  as double?,
        savingsGoal: freezed == savingsGoal
            ? _value.savingsGoal
            : savingsGoal // ignore: cast_nullable_to_non_nullable
                  as double?,
        targetSleepHours: freezed == targetSleepHours
            ? _value.targetSleepHours
            : targetSleepHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        idealBedtime: freezed == idealBedtime
            ? _value.idealBedtime
            : idealBedtime // ignore: cast_nullable_to_non_nullable
                  as String?,
        targetHours: freezed == targetHours
            ? _value.targetHours
            : targetHours // ignore: cast_nullable_to_non_nullable
                  as int?,
        focusGoal: freezed == focusGoal
            ? _value.focusGoal
            : focusGoal // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetIntake: freezed == targetIntake
            ? _value.targetIntake
            : targetIntake // ignore: cast_nullable_to_non_nullable
                  as int?,
        bodyWeight: freezed == bodyWeight
            ? _value.bodyWeight
            : bodyWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HabitConfigModelImpl implements _HabitConfigModel {
  const _$HabitConfigModelImpl({
    @JsonKey(name: 'target_meals') this.targetMeals,
    @JsonKey(name: 'track_macros') this.trackMacros,
    @JsonKey(name: 'target_workouts') this.targetWorkouts,
    @JsonKey(name: 'preferred_types') final List<String>? preferredTypes,
    @JsonKey(name: 'monthly_budget') this.monthlyBudget,
    @JsonKey(name: 'savings_goal') this.savingsGoal,
    @JsonKey(name: 'target_sleep_hours') this.targetSleepHours,
    @JsonKey(name: 'ideal_bedtime') this.idealBedtime,
    @JsonKey(name: 'target_hours') this.targetHours,
    @JsonKey(name: 'focus_goal') this.focusGoal,
    @JsonKey(name: 'target_intake') this.targetIntake,
    @JsonKey(name: 'body_weight') this.bodyWeight,
  }) : _preferredTypes = preferredTypes;

  factory _$HabitConfigModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HabitConfigModelImplFromJson(json);

  // Food-specific
  @override
  @JsonKey(name: 'target_meals')
  final int? targetMeals;
  @override
  @JsonKey(name: 'track_macros')
  final bool? trackMacros;
  // Exercise-specific
  @override
  @JsonKey(name: 'target_workouts')
  final int? targetWorkouts;
  final List<String>? _preferredTypes;
  @override
  @JsonKey(name: 'preferred_types')
  List<String>? get preferredTypes {
    final value = _preferredTypes;
    if (value == null) return null;
    if (_preferredTypes is EqualUnmodifiableListView) return _preferredTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // Financial-specific
  @override
  @JsonKey(name: 'monthly_budget')
  final double? monthlyBudget;
  @override
  @JsonKey(name: 'savings_goal')
  final double? savingsGoal;
  // Sleep-specific
  @override
  @JsonKey(name: 'target_sleep_hours')
  final double? targetSleepHours;
  @override
  @JsonKey(name: 'ideal_bedtime')
  final String? idealBedtime;
  // Study-specific
  @override
  @JsonKey(name: 'target_hours')
  final int? targetHours;
  @override
  @JsonKey(name: 'focus_goal')
  final int? focusGoal;
  // Water-specific
  @override
  @JsonKey(name: 'target_intake')
  final int? targetIntake;
  // ml
  @override
  @JsonKey(name: 'body_weight')
  final double? bodyWeight;

  @override
  String toString() {
    return 'HabitConfigModel(targetMeals: $targetMeals, trackMacros: $trackMacros, targetWorkouts: $targetWorkouts, preferredTypes: $preferredTypes, monthlyBudget: $monthlyBudget, savingsGoal: $savingsGoal, targetSleepHours: $targetSleepHours, idealBedtime: $idealBedtime, targetHours: $targetHours, focusGoal: $focusGoal, targetIntake: $targetIntake, bodyWeight: $bodyWeight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HabitConfigModelImpl &&
            (identical(other.targetMeals, targetMeals) ||
                other.targetMeals == targetMeals) &&
            (identical(other.trackMacros, trackMacros) ||
                other.trackMacros == trackMacros) &&
            (identical(other.targetWorkouts, targetWorkouts) ||
                other.targetWorkouts == targetWorkouts) &&
            const DeepCollectionEquality().equals(
              other._preferredTypes,
              _preferredTypes,
            ) &&
            (identical(other.monthlyBudget, monthlyBudget) ||
                other.monthlyBudget == monthlyBudget) &&
            (identical(other.savingsGoal, savingsGoal) ||
                other.savingsGoal == savingsGoal) &&
            (identical(other.targetSleepHours, targetSleepHours) ||
                other.targetSleepHours == targetSleepHours) &&
            (identical(other.idealBedtime, idealBedtime) ||
                other.idealBedtime == idealBedtime) &&
            (identical(other.targetHours, targetHours) ||
                other.targetHours == targetHours) &&
            (identical(other.focusGoal, focusGoal) ||
                other.focusGoal == focusGoal) &&
            (identical(other.targetIntake, targetIntake) ||
                other.targetIntake == targetIntake) &&
            (identical(other.bodyWeight, bodyWeight) ||
                other.bodyWeight == bodyWeight));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    targetMeals,
    trackMacros,
    targetWorkouts,
    const DeepCollectionEquality().hash(_preferredTypes),
    monthlyBudget,
    savingsGoal,
    targetSleepHours,
    idealBedtime,
    targetHours,
    focusGoal,
    targetIntake,
    bodyWeight,
  );

  /// Create a copy of HabitConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HabitConfigModelImplCopyWith<_$HabitConfigModelImpl> get copyWith =>
      __$$HabitConfigModelImplCopyWithImpl<_$HabitConfigModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$HabitConfigModelImplToJson(this);
  }
}

abstract class _HabitConfigModel implements HabitConfigModel {
  const factory _HabitConfigModel({
    @JsonKey(name: 'target_meals') final int? targetMeals,
    @JsonKey(name: 'track_macros') final bool? trackMacros,
    @JsonKey(name: 'target_workouts') final int? targetWorkouts,
    @JsonKey(name: 'preferred_types') final List<String>? preferredTypes,
    @JsonKey(name: 'monthly_budget') final double? monthlyBudget,
    @JsonKey(name: 'savings_goal') final double? savingsGoal,
    @JsonKey(name: 'target_sleep_hours') final double? targetSleepHours,
    @JsonKey(name: 'ideal_bedtime') final String? idealBedtime,
    @JsonKey(name: 'target_hours') final int? targetHours,
    @JsonKey(name: 'focus_goal') final int? focusGoal,
    @JsonKey(name: 'target_intake') final int? targetIntake,
    @JsonKey(name: 'body_weight') final double? bodyWeight,
  }) = _$HabitConfigModelImpl;

  factory _HabitConfigModel.fromJson(Map<String, dynamic> json) =
      _$HabitConfigModelImpl.fromJson;

  // Food-specific
  @override
  @JsonKey(name: 'target_meals')
  int? get targetMeals;
  @override
  @JsonKey(name: 'track_macros')
  bool? get trackMacros; // Exercise-specific
  @override
  @JsonKey(name: 'target_workouts')
  int? get targetWorkouts;
  @override
  @JsonKey(name: 'preferred_types')
  List<String>? get preferredTypes; // Financial-specific
  @override
  @JsonKey(name: 'monthly_budget')
  double? get monthlyBudget;
  @override
  @JsonKey(name: 'savings_goal')
  double? get savingsGoal; // Sleep-specific
  @override
  @JsonKey(name: 'target_sleep_hours')
  double? get targetSleepHours;
  @override
  @JsonKey(name: 'ideal_bedtime')
  String? get idealBedtime; // Study-specific
  @override
  @JsonKey(name: 'target_hours')
  int? get targetHours;
  @override
  @JsonKey(name: 'focus_goal')
  int? get focusGoal; // Water-specific
  @override
  @JsonKey(name: 'target_intake')
  int? get targetIntake; // ml
  @override
  @JsonKey(name: 'body_weight')
  double? get bodyWeight;

  /// Create a copy of HabitConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HabitConfigModelImplCopyWith<_$HabitConfigModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HabitModel _$HabitModelFromJson(Map<String, dynamic> json) {
  return _HabitModel.fromJson(json);
}

/// @nodoc
mixin _$HabitModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_type')
  String get habitType => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_streak')
  int get currentStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'longest_streak')
  int get longestStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_logs')
  int get totalLogs => throw _privateConstructorUsedError;
  HabitConfigModel get config => throw _privateConstructorUsedError;
  @JsonKey(name: 'ai_insights')
  List<String> get aiInsights => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_analyzed')
  DateTime? get lastAnalyzed => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this HabitModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HabitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HabitModelCopyWith<HabitModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HabitModelCopyWith<$Res> {
  factory $HabitModelCopyWith(
    HabitModel value,
    $Res Function(HabitModel) then,
  ) = _$HabitModelCopyWithImpl<$Res, HabitModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_type') String habitType,
    String name,
    String? description,
    String color,
    String? icon,
    @JsonKey(name: 'is_active') bool isActive,
    @JsonKey(name: 'current_streak') int currentStreak,
    @JsonKey(name: 'longest_streak') int longestStreak,
    @JsonKey(name: 'total_logs') int totalLogs,
    HabitConfigModel config,
    @JsonKey(name: 'ai_insights') List<String> aiInsights,
    @JsonKey(name: 'last_analyzed') DateTime? lastAnalyzed,
    @JsonKey(name: 'created_at') DateTime createdAt,
    @JsonKey(name: 'updated_at') DateTime updatedAt,
  });

  $HabitConfigModelCopyWith<$Res> get config;
}

/// @nodoc
class _$HabitModelCopyWithImpl<$Res, $Val extends HabitModel>
    implements $HabitModelCopyWith<$Res> {
  _$HabitModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HabitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitType = null,
    Object? name = null,
    Object? description = freezed,
    Object? color = null,
    Object? icon = freezed,
    Object? isActive = null,
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalLogs = null,
    Object? config = null,
    Object? aiInsights = null,
    Object? lastAnalyzed = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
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
            habitType: null == habitType
                ? _value.habitType
                : habitType // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentStreak: null == currentStreak
                ? _value.currentStreak
                : currentStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            longestStreak: null == longestStreak
                ? _value.longestStreak
                : longestStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            totalLogs: null == totalLogs
                ? _value.totalLogs
                : totalLogs // ignore: cast_nullable_to_non_nullable
                      as int,
            config: null == config
                ? _value.config
                : config // ignore: cast_nullable_to_non_nullable
                      as HabitConfigModel,
            aiInsights: null == aiInsights
                ? _value.aiInsights
                : aiInsights // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            lastAnalyzed: freezed == lastAnalyzed
                ? _value.lastAnalyzed
                : lastAnalyzed // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }

  /// Create a copy of HabitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HabitConfigModelCopyWith<$Res> get config {
    return $HabitConfigModelCopyWith<$Res>(_value.config, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HabitModelImplCopyWith<$Res>
    implements $HabitModelCopyWith<$Res> {
  factory _$$HabitModelImplCopyWith(
    _$HabitModelImpl value,
    $Res Function(_$HabitModelImpl) then,
  ) = __$$HabitModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_type') String habitType,
    String name,
    String? description,
    String color,
    String? icon,
    @JsonKey(name: 'is_active') bool isActive,
    @JsonKey(name: 'current_streak') int currentStreak,
    @JsonKey(name: 'longest_streak') int longestStreak,
    @JsonKey(name: 'total_logs') int totalLogs,
    HabitConfigModel config,
    @JsonKey(name: 'ai_insights') List<String> aiInsights,
    @JsonKey(name: 'last_analyzed') DateTime? lastAnalyzed,
    @JsonKey(name: 'created_at') DateTime createdAt,
    @JsonKey(name: 'updated_at') DateTime updatedAt,
  });

  @override
  $HabitConfigModelCopyWith<$Res> get config;
}

/// @nodoc
class __$$HabitModelImplCopyWithImpl<$Res>
    extends _$HabitModelCopyWithImpl<$Res, _$HabitModelImpl>
    implements _$$HabitModelImplCopyWith<$Res> {
  __$$HabitModelImplCopyWithImpl(
    _$HabitModelImpl _value,
    $Res Function(_$HabitModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HabitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitType = null,
    Object? name = null,
    Object? description = freezed,
    Object? color = null,
    Object? icon = freezed,
    Object? isActive = null,
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalLogs = null,
    Object? config = null,
    Object? aiInsights = null,
    Object? lastAnalyzed = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$HabitModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        habitType: null == habitType
            ? _value.habitType
            : habitType // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentStreak: null == currentStreak
            ? _value.currentStreak
            : currentStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        longestStreak: null == longestStreak
            ? _value.longestStreak
            : longestStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        totalLogs: null == totalLogs
            ? _value.totalLogs
            : totalLogs // ignore: cast_nullable_to_non_nullable
                  as int,
        config: null == config
            ? _value.config
            : config // ignore: cast_nullable_to_non_nullable
                  as HabitConfigModel,
        aiInsights: null == aiInsights
            ? _value._aiInsights
            : aiInsights // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        lastAnalyzed: freezed == lastAnalyzed
            ? _value.lastAnalyzed
            : lastAnalyzed // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HabitModelImpl implements _HabitModel {
  const _$HabitModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_type') required this.habitType,
    required this.name,
    this.description,
    required this.color,
    this.icon,
    @JsonKey(name: 'is_active') required this.isActive,
    @JsonKey(name: 'current_streak') required this.currentStreak,
    @JsonKey(name: 'longest_streak') required this.longestStreak,
    @JsonKey(name: 'total_logs') required this.totalLogs,
    required this.config,
    @JsonKey(name: 'ai_insights') required final List<String> aiInsights,
    @JsonKey(name: 'last_analyzed') this.lastAnalyzed,
    @JsonKey(name: 'created_at') required this.createdAt,
    @JsonKey(name: 'updated_at') required this.updatedAt,
  }) : _aiInsights = aiInsights;

  factory _$HabitModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HabitModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'habit_type')
  final String habitType;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String color;
  @override
  final String? icon;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'current_streak')
  final int currentStreak;
  @override
  @JsonKey(name: 'longest_streak')
  final int longestStreak;
  @override
  @JsonKey(name: 'total_logs')
  final int totalLogs;
  @override
  final HabitConfigModel config;
  final List<String> _aiInsights;
  @override
  @JsonKey(name: 'ai_insights')
  List<String> get aiInsights {
    if (_aiInsights is EqualUnmodifiableListView) return _aiInsights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_aiInsights);
  }

  @override
  @JsonKey(name: 'last_analyzed')
  final DateTime? lastAnalyzed;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'HabitModel(id: $id, userId: $userId, habitType: $habitType, name: $name, description: $description, color: $color, icon: $icon, isActive: $isActive, currentStreak: $currentStreak, longestStreak: $longestStreak, totalLogs: $totalLogs, config: $config, aiInsights: $aiInsights, lastAnalyzed: $lastAnalyzed, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HabitModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitType, habitType) ||
                other.habitType == habitType) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak) &&
            (identical(other.longestStreak, longestStreak) ||
                other.longestStreak == longestStreak) &&
            (identical(other.totalLogs, totalLogs) ||
                other.totalLogs == totalLogs) &&
            (identical(other.config, config) || other.config == config) &&
            const DeepCollectionEquality().equals(
              other._aiInsights,
              _aiInsights,
            ) &&
            (identical(other.lastAnalyzed, lastAnalyzed) ||
                other.lastAnalyzed == lastAnalyzed) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    habitType,
    name,
    description,
    color,
    icon,
    isActive,
    currentStreak,
    longestStreak,
    totalLogs,
    config,
    const DeepCollectionEquality().hash(_aiInsights),
    lastAnalyzed,
    createdAt,
    updatedAt,
  );

  /// Create a copy of HabitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HabitModelImplCopyWith<_$HabitModelImpl> get copyWith =>
      __$$HabitModelImplCopyWithImpl<_$HabitModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HabitModelImplToJson(this);
  }
}

abstract class _HabitModel implements HabitModel {
  const factory _HabitModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_type') required final String habitType,
    required final String name,
    final String? description,
    required final String color,
    final String? icon,
    @JsonKey(name: 'is_active') required final bool isActive,
    @JsonKey(name: 'current_streak') required final int currentStreak,
    @JsonKey(name: 'longest_streak') required final int longestStreak,
    @JsonKey(name: 'total_logs') required final int totalLogs,
    required final HabitConfigModel config,
    @JsonKey(name: 'ai_insights') required final List<String> aiInsights,
    @JsonKey(name: 'last_analyzed') final DateTime? lastAnalyzed,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
    @JsonKey(name: 'updated_at') required final DateTime updatedAt,
  }) = _$HabitModelImpl;

  factory _HabitModel.fromJson(Map<String, dynamic> json) =
      _$HabitModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'habit_type')
  String get habitType;
  @override
  String get name;
  @override
  String? get description;
  @override
  String get color;
  @override
  String? get icon;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'current_streak')
  int get currentStreak;
  @override
  @JsonKey(name: 'longest_streak')
  int get longestStreak;
  @override
  @JsonKey(name: 'total_logs')
  int get totalLogs;
  @override
  HabitConfigModel get config;
  @override
  @JsonKey(name: 'ai_insights')
  List<String> get aiInsights;
  @override
  @JsonKey(name: 'last_analyzed')
  DateTime? get lastAnalyzed;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of HabitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HabitModelImplCopyWith<_$HabitModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateHabitDto _$CreateHabitDtoFromJson(Map<String, dynamic> json) {
  return _CreateHabitDto.fromJson(json);
}

/// @nodoc
mixin _$CreateHabitDto {
  @JsonKey(name: 'habit_type')
  String get habitType => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  HabitConfigModel get config => throw _privateConstructorUsedError;

  /// Serializes this CreateHabitDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateHabitDtoCopyWith<CreateHabitDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateHabitDtoCopyWith<$Res> {
  factory $CreateHabitDtoCopyWith(
    CreateHabitDto value,
    $Res Function(CreateHabitDto) then,
  ) = _$CreateHabitDtoCopyWithImpl<$Res, CreateHabitDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'habit_type') String habitType,
    String name,
    String? description,
    String color,
    String? icon,
    @JsonKey(name: 'is_active') bool isActive,
    HabitConfigModel config,
  });

  $HabitConfigModelCopyWith<$Res> get config;
}

/// @nodoc
class _$CreateHabitDtoCopyWithImpl<$Res, $Val extends CreateHabitDto>
    implements $CreateHabitDtoCopyWith<$Res> {
  _$CreateHabitDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? habitType = null,
    Object? name = null,
    Object? description = freezed,
    Object? color = null,
    Object? icon = freezed,
    Object? isActive = null,
    Object? config = null,
  }) {
    return _then(
      _value.copyWith(
            habitType: null == habitType
                ? _value.habitType
                : habitType // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            config: null == config
                ? _value.config
                : config // ignore: cast_nullable_to_non_nullable
                      as HabitConfigModel,
          )
          as $Val,
    );
  }

  /// Create a copy of CreateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HabitConfigModelCopyWith<$Res> get config {
    return $HabitConfigModelCopyWith<$Res>(_value.config, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateHabitDtoImplCopyWith<$Res>
    implements $CreateHabitDtoCopyWith<$Res> {
  factory _$$CreateHabitDtoImplCopyWith(
    _$CreateHabitDtoImpl value,
    $Res Function(_$CreateHabitDtoImpl) then,
  ) = __$$CreateHabitDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'habit_type') String habitType,
    String name,
    String? description,
    String color,
    String? icon,
    @JsonKey(name: 'is_active') bool isActive,
    HabitConfigModel config,
  });

  @override
  $HabitConfigModelCopyWith<$Res> get config;
}

/// @nodoc
class __$$CreateHabitDtoImplCopyWithImpl<$Res>
    extends _$CreateHabitDtoCopyWithImpl<$Res, _$CreateHabitDtoImpl>
    implements _$$CreateHabitDtoImplCopyWith<$Res> {
  __$$CreateHabitDtoImplCopyWithImpl(
    _$CreateHabitDtoImpl _value,
    $Res Function(_$CreateHabitDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? habitType = null,
    Object? name = null,
    Object? description = freezed,
    Object? color = null,
    Object? icon = freezed,
    Object? isActive = null,
    Object? config = null,
  }) {
    return _then(
      _$CreateHabitDtoImpl(
        habitType: null == habitType
            ? _value.habitType
            : habitType // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        config: null == config
            ? _value.config
            : config // ignore: cast_nullable_to_non_nullable
                  as HabitConfigModel,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateHabitDtoImpl implements _CreateHabitDto {
  const _$CreateHabitDtoImpl({
    @JsonKey(name: 'habit_type') required this.habitType,
    required this.name,
    this.description,
    this.color = '#3B82F6',
    this.icon,
    @JsonKey(name: 'is_active') this.isActive = true,
    this.config = const HabitConfigModel(),
  });

  factory _$CreateHabitDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateHabitDtoImplFromJson(json);

  @override
  @JsonKey(name: 'habit_type')
  final String habitType;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey()
  final String color;
  @override
  final String? icon;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey()
  final HabitConfigModel config;

  @override
  String toString() {
    return 'CreateHabitDto(habitType: $habitType, name: $name, description: $description, color: $color, icon: $icon, isActive: $isActive, config: $config)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateHabitDtoImpl &&
            (identical(other.habitType, habitType) ||
                other.habitType == habitType) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.config, config) || other.config == config));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    habitType,
    name,
    description,
    color,
    icon,
    isActive,
    config,
  );

  /// Create a copy of CreateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateHabitDtoImplCopyWith<_$CreateHabitDtoImpl> get copyWith =>
      __$$CreateHabitDtoImplCopyWithImpl<_$CreateHabitDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateHabitDtoImplToJson(this);
  }
}

abstract class _CreateHabitDto implements CreateHabitDto {
  const factory _CreateHabitDto({
    @JsonKey(name: 'habit_type') required final String habitType,
    required final String name,
    final String? description,
    final String color,
    final String? icon,
    @JsonKey(name: 'is_active') final bool isActive,
    final HabitConfigModel config,
  }) = _$CreateHabitDtoImpl;

  factory _CreateHabitDto.fromJson(Map<String, dynamic> json) =
      _$CreateHabitDtoImpl.fromJson;

  @override
  @JsonKey(name: 'habit_type')
  String get habitType;
  @override
  String get name;
  @override
  String? get description;
  @override
  String get color;
  @override
  String? get icon;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  HabitConfigModel get config;

  /// Create a copy of CreateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateHabitDtoImplCopyWith<_$CreateHabitDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateHabitDto _$UpdateHabitDtoFromJson(Map<String, dynamic> json) {
  return _UpdateHabitDto.fromJson(json);
}

/// @nodoc
mixin _$UpdateHabitDto {
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool? get isActive => throw _privateConstructorUsedError;
  HabitConfigModel? get config => throw _privateConstructorUsedError;

  /// Serializes this UpdateHabitDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateHabitDtoCopyWith<UpdateHabitDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateHabitDtoCopyWith<$Res> {
  factory $UpdateHabitDtoCopyWith(
    UpdateHabitDto value,
    $Res Function(UpdateHabitDto) then,
  ) = _$UpdateHabitDtoCopyWithImpl<$Res, UpdateHabitDto>;
  @useResult
  $Res call({
    String? name,
    String? description,
    String? color,
    String? icon,
    @JsonKey(name: 'is_active') bool? isActive,
    HabitConfigModel? config,
  });

  $HabitConfigModelCopyWith<$Res>? get config;
}

/// @nodoc
class _$UpdateHabitDtoCopyWithImpl<$Res, $Val extends UpdateHabitDto>
    implements $UpdateHabitDtoCopyWith<$Res> {
  _$UpdateHabitDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? color = freezed,
    Object? icon = freezed,
    Object? isActive = freezed,
    Object? config = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: freezed == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool?,
            config: freezed == config
                ? _value.config
                : config // ignore: cast_nullable_to_non_nullable
                      as HabitConfigModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of UpdateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HabitConfigModelCopyWith<$Res>? get config {
    if (_value.config == null) {
      return null;
    }

    return $HabitConfigModelCopyWith<$Res>(_value.config!, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateHabitDtoImplCopyWith<$Res>
    implements $UpdateHabitDtoCopyWith<$Res> {
  factory _$$UpdateHabitDtoImplCopyWith(
    _$UpdateHabitDtoImpl value,
    $Res Function(_$UpdateHabitDtoImpl) then,
  ) = __$$UpdateHabitDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? description,
    String? color,
    String? icon,
    @JsonKey(name: 'is_active') bool? isActive,
    HabitConfigModel? config,
  });

  @override
  $HabitConfigModelCopyWith<$Res>? get config;
}

/// @nodoc
class __$$UpdateHabitDtoImplCopyWithImpl<$Res>
    extends _$UpdateHabitDtoCopyWithImpl<$Res, _$UpdateHabitDtoImpl>
    implements _$$UpdateHabitDtoImplCopyWith<$Res> {
  __$$UpdateHabitDtoImplCopyWithImpl(
    _$UpdateHabitDtoImpl _value,
    $Res Function(_$UpdateHabitDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? color = freezed,
    Object? icon = freezed,
    Object? isActive = freezed,
    Object? config = freezed,
  }) {
    return _then(
      _$UpdateHabitDtoImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: freezed == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool?,
        config: freezed == config
            ? _value.config
            : config // ignore: cast_nullable_to_non_nullable
                  as HabitConfigModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateHabitDtoImpl implements _UpdateHabitDto {
  const _$UpdateHabitDtoImpl({
    this.name,
    this.description,
    this.color,
    this.icon,
    @JsonKey(name: 'is_active') this.isActive,
    this.config,
  });

  factory _$UpdateHabitDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateHabitDtoImplFromJson(json);

  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? color;
  @override
  final String? icon;
  @override
  @JsonKey(name: 'is_active')
  final bool? isActive;
  @override
  final HabitConfigModel? config;

  @override
  String toString() {
    return 'UpdateHabitDto(name: $name, description: $description, color: $color, icon: $icon, isActive: $isActive, config: $config)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateHabitDtoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.config, config) || other.config == config));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    color,
    icon,
    isActive,
    config,
  );

  /// Create a copy of UpdateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateHabitDtoImplCopyWith<_$UpdateHabitDtoImpl> get copyWith =>
      __$$UpdateHabitDtoImplCopyWithImpl<_$UpdateHabitDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateHabitDtoImplToJson(this);
  }
}

abstract class _UpdateHabitDto implements UpdateHabitDto {
  const factory _UpdateHabitDto({
    final String? name,
    final String? description,
    final String? color,
    final String? icon,
    @JsonKey(name: 'is_active') final bool? isActive,
    final HabitConfigModel? config,
  }) = _$UpdateHabitDtoImpl;

  factory _UpdateHabitDto.fromJson(Map<String, dynamic> json) =
      _$UpdateHabitDtoImpl.fromJson;

  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get color;
  @override
  String? get icon;
  @override
  @JsonKey(name: 'is_active')
  bool? get isActive;
  @override
  HabitConfigModel? get config;

  /// Create a copy of UpdateHabitDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateHabitDtoImplCopyWith<_$UpdateHabitDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HabitStatsModel _$HabitStatsModelFromJson(Map<String, dynamic> json) {
  return _HabitStatsModel.fromJson(json);
}

/// @nodoc
mixin _$HabitStatsModel {
  @JsonKey(name: 'total_habits')
  int get totalHabits => throw _privateConstructorUsedError;
  @JsonKey(name: 'active_habits')
  int get activeHabits => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_logs')
  int get totalLogs => throw _privateConstructorUsedError;
  @JsonKey(name: 'longest_streak')
  int get longestStreak => throw _privateConstructorUsedError;
  @JsonKey(name: 'habits_by_type')
  Map<String, int> get habitsByType => throw _privateConstructorUsedError;

  /// Serializes this HabitStatsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HabitStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HabitStatsModelCopyWith<HabitStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HabitStatsModelCopyWith<$Res> {
  factory $HabitStatsModelCopyWith(
    HabitStatsModel value,
    $Res Function(HabitStatsModel) then,
  ) = _$HabitStatsModelCopyWithImpl<$Res, HabitStatsModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'total_habits') int totalHabits,
    @JsonKey(name: 'active_habits') int activeHabits,
    @JsonKey(name: 'total_logs') int totalLogs,
    @JsonKey(name: 'longest_streak') int longestStreak,
    @JsonKey(name: 'habits_by_type') Map<String, int> habitsByType,
  });
}

/// @nodoc
class _$HabitStatsModelCopyWithImpl<$Res, $Val extends HabitStatsModel>
    implements $HabitStatsModelCopyWith<$Res> {
  _$HabitStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HabitStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalHabits = null,
    Object? activeHabits = null,
    Object? totalLogs = null,
    Object? longestStreak = null,
    Object? habitsByType = null,
  }) {
    return _then(
      _value.copyWith(
            totalHabits: null == totalHabits
                ? _value.totalHabits
                : totalHabits // ignore: cast_nullable_to_non_nullable
                      as int,
            activeHabits: null == activeHabits
                ? _value.activeHabits
                : activeHabits // ignore: cast_nullable_to_non_nullable
                      as int,
            totalLogs: null == totalLogs
                ? _value.totalLogs
                : totalLogs // ignore: cast_nullable_to_non_nullable
                      as int,
            longestStreak: null == longestStreak
                ? _value.longestStreak
                : longestStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            habitsByType: null == habitsByType
                ? _value.habitsByType
                : habitsByType // ignore: cast_nullable_to_non_nullable
                      as Map<String, int>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HabitStatsModelImplCopyWith<$Res>
    implements $HabitStatsModelCopyWith<$Res> {
  factory _$$HabitStatsModelImplCopyWith(
    _$HabitStatsModelImpl value,
    $Res Function(_$HabitStatsModelImpl) then,
  ) = __$$HabitStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'total_habits') int totalHabits,
    @JsonKey(name: 'active_habits') int activeHabits,
    @JsonKey(name: 'total_logs') int totalLogs,
    @JsonKey(name: 'longest_streak') int longestStreak,
    @JsonKey(name: 'habits_by_type') Map<String, int> habitsByType,
  });
}

/// @nodoc
class __$$HabitStatsModelImplCopyWithImpl<$Res>
    extends _$HabitStatsModelCopyWithImpl<$Res, _$HabitStatsModelImpl>
    implements _$$HabitStatsModelImplCopyWith<$Res> {
  __$$HabitStatsModelImplCopyWithImpl(
    _$HabitStatsModelImpl _value,
    $Res Function(_$HabitStatsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HabitStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalHabits = null,
    Object? activeHabits = null,
    Object? totalLogs = null,
    Object? longestStreak = null,
    Object? habitsByType = null,
  }) {
    return _then(
      _$HabitStatsModelImpl(
        totalHabits: null == totalHabits
            ? _value.totalHabits
            : totalHabits // ignore: cast_nullable_to_non_nullable
                  as int,
        activeHabits: null == activeHabits
            ? _value.activeHabits
            : activeHabits // ignore: cast_nullable_to_non_nullable
                  as int,
        totalLogs: null == totalLogs
            ? _value.totalLogs
            : totalLogs // ignore: cast_nullable_to_non_nullable
                  as int,
        longestStreak: null == longestStreak
            ? _value.longestStreak
            : longestStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        habitsByType: null == habitsByType
            ? _value._habitsByType
            : habitsByType // ignore: cast_nullable_to_non_nullable
                  as Map<String, int>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HabitStatsModelImpl implements _HabitStatsModel {
  const _$HabitStatsModelImpl({
    @JsonKey(name: 'total_habits') required this.totalHabits,
    @JsonKey(name: 'active_habits') required this.activeHabits,
    @JsonKey(name: 'total_logs') required this.totalLogs,
    @JsonKey(name: 'longest_streak') required this.longestStreak,
    @JsonKey(name: 'habits_by_type')
    required final Map<String, int> habitsByType,
  }) : _habitsByType = habitsByType;

  factory _$HabitStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HabitStatsModelImplFromJson(json);

  @override
  @JsonKey(name: 'total_habits')
  final int totalHabits;
  @override
  @JsonKey(name: 'active_habits')
  final int activeHabits;
  @override
  @JsonKey(name: 'total_logs')
  final int totalLogs;
  @override
  @JsonKey(name: 'longest_streak')
  final int longestStreak;
  final Map<String, int> _habitsByType;
  @override
  @JsonKey(name: 'habits_by_type')
  Map<String, int> get habitsByType {
    if (_habitsByType is EqualUnmodifiableMapView) return _habitsByType;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_habitsByType);
  }

  @override
  String toString() {
    return 'HabitStatsModel(totalHabits: $totalHabits, activeHabits: $activeHabits, totalLogs: $totalLogs, longestStreak: $longestStreak, habitsByType: $habitsByType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HabitStatsModelImpl &&
            (identical(other.totalHabits, totalHabits) ||
                other.totalHabits == totalHabits) &&
            (identical(other.activeHabits, activeHabits) ||
                other.activeHabits == activeHabits) &&
            (identical(other.totalLogs, totalLogs) ||
                other.totalLogs == totalLogs) &&
            (identical(other.longestStreak, longestStreak) ||
                other.longestStreak == longestStreak) &&
            const DeepCollectionEquality().equals(
              other._habitsByType,
              _habitsByType,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalHabits,
    activeHabits,
    totalLogs,
    longestStreak,
    const DeepCollectionEquality().hash(_habitsByType),
  );

  /// Create a copy of HabitStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HabitStatsModelImplCopyWith<_$HabitStatsModelImpl> get copyWith =>
      __$$HabitStatsModelImplCopyWithImpl<_$HabitStatsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$HabitStatsModelImplToJson(this);
  }
}

abstract class _HabitStatsModel implements HabitStatsModel {
  const factory _HabitStatsModel({
    @JsonKey(name: 'total_habits') required final int totalHabits,
    @JsonKey(name: 'active_habits') required final int activeHabits,
    @JsonKey(name: 'total_logs') required final int totalLogs,
    @JsonKey(name: 'longest_streak') required final int longestStreak,
    @JsonKey(name: 'habits_by_type')
    required final Map<String, int> habitsByType,
  }) = _$HabitStatsModelImpl;

  factory _HabitStatsModel.fromJson(Map<String, dynamic> json) =
      _$HabitStatsModelImpl.fromJson;

  @override
  @JsonKey(name: 'total_habits')
  int get totalHabits;
  @override
  @JsonKey(name: 'active_habits')
  int get activeHabits;
  @override
  @JsonKey(name: 'total_logs')
  int get totalLogs;
  @override
  @JsonKey(name: 'longest_streak')
  int get longestStreak;
  @override
  @JsonKey(name: 'habits_by_type')
  Map<String, int> get habitsByType;

  /// Create a copy of HabitStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HabitStatsModelImplCopyWith<_$HabitStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
