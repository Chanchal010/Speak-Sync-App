// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FoodLogModel _$FoodLogModelFromJson(Map<String, dynamic> json) {
  return _FoodLogModel.fromJson(json);
}

/// @nodoc
mixin _$FoodLogModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_id')
  String get habitId => throw _privateConstructorUsedError; // Core fields
  @JsonKey(name: 'meal_type')
  String get mealType => throw _privateConstructorUsedError; // breakfast, lunch, dinner, snack
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get portion =>
      throw _privateConstructorUsedError; // small, medium, large
  // AI Training fields
  @JsonKey(name: 'hunger_level')
  int? get hungerLevel => throw _privateConstructorUsedError; // 1-10 before eating
  @JsonKey(name: 'satisfaction_level')
  int? get satisfactionLevel => throw _privateConstructorUsedError; // 1-10 after eating
  @JsonKey(name: 'eating_speed')
  String? get eatingSpeed => throw _privateConstructorUsedError; // slow, moderate, fast
  @JsonKey(name: 'emotional_state')
  String? get emotionalState => throw _privateConstructorUsedError; // stressed, happy, neutral, sad
  String? get location =>
      throw _privateConstructorUsedError; // home, restaurant, work, car
  @JsonKey(name: 'social_context')
  String? get socialContext => throw _privateConstructorUsedError; // alone, family, friends, business
  @JsonKey(name: 'distraction_level')
  int? get distractionLevel => throw _privateConstructorUsedError; // 1-5 (phone/TV while eating)
  // Nutrition (optional)
  @JsonKey(name: 'estimated_calories')
  int? get estimatedCalories => throw _privateConstructorUsedError; // Voice & context
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript => throw _privateConstructorUsedError;
  @JsonKey(name: 'sentiment_score')
  double? get sentimentScore => throw _privateConstructorUsedError; // -1.0 to 1.0
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this FoodLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FoodLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodLogModelCopyWith<FoodLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodLogModelCopyWith<$Res> {
  factory $FoodLogModelCopyWith(
    FoodLogModel value,
    $Res Function(FoodLogModel) then,
  ) = _$FoodLogModelCopyWithImpl<$Res, FoodLogModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'meal_type') String mealType,
    DateTime timestamp,
    String description,
    String portion,
    @JsonKey(name: 'hunger_level') int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') String? eatingSpeed,
    @JsonKey(name: 'emotional_state') String? emotionalState,
    String? location,
    @JsonKey(name: 'social_context') String? socialContext,
    @JsonKey(name: 'distraction_level') int? distractionLevel,
    @JsonKey(name: 'estimated_calories') int? estimatedCalories,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$FoodLogModelCopyWithImpl<$Res, $Val extends FoodLogModel>
    implements $FoodLogModelCopyWith<$Res> {
  _$FoodLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? mealType = null,
    Object? timestamp = null,
    Object? description = null,
    Object? portion = null,
    Object? hungerLevel = freezed,
    Object? satisfactionLevel = freezed,
    Object? eatingSpeed = freezed,
    Object? emotionalState = freezed,
    Object? location = freezed,
    Object? socialContext = freezed,
    Object? distractionLevel = freezed,
    Object? estimatedCalories = freezed,
    Object? voiceTranscript = freezed,
    Object? sentimentScore = freezed,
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
            mealType: null == mealType
                ? _value.mealType
                : mealType // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            portion: null == portion
                ? _value.portion
                : portion // ignore: cast_nullable_to_non_nullable
                      as String,
            hungerLevel: freezed == hungerLevel
                ? _value.hungerLevel
                : hungerLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            satisfactionLevel: freezed == satisfactionLevel
                ? _value.satisfactionLevel
                : satisfactionLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            eatingSpeed: freezed == eatingSpeed
                ? _value.eatingSpeed
                : eatingSpeed // ignore: cast_nullable_to_non_nullable
                      as String?,
            emotionalState: freezed == emotionalState
                ? _value.emotionalState
                : emotionalState // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            socialContext: freezed == socialContext
                ? _value.socialContext
                : socialContext // ignore: cast_nullable_to_non_nullable
                      as String?,
            distractionLevel: freezed == distractionLevel
                ? _value.distractionLevel
                : distractionLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            estimatedCalories: freezed == estimatedCalories
                ? _value.estimatedCalories
                : estimatedCalories // ignore: cast_nullable_to_non_nullable
                      as int?,
            voiceTranscript: freezed == voiceTranscript
                ? _value.voiceTranscript
                : voiceTranscript // ignore: cast_nullable_to_non_nullable
                      as String?,
            sentimentScore: freezed == sentimentScore
                ? _value.sentimentScore
                : sentimentScore // ignore: cast_nullable_to_non_nullable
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
abstract class _$$FoodLogModelImplCopyWith<$Res>
    implements $FoodLogModelCopyWith<$Res> {
  factory _$$FoodLogModelImplCopyWith(
    _$FoodLogModelImpl value,
    $Res Function(_$FoodLogModelImpl) then,
  ) = __$$FoodLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'meal_type') String mealType,
    DateTime timestamp,
    String description,
    String portion,
    @JsonKey(name: 'hunger_level') int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') String? eatingSpeed,
    @JsonKey(name: 'emotional_state') String? emotionalState,
    String? location,
    @JsonKey(name: 'social_context') String? socialContext,
    @JsonKey(name: 'distraction_level') int? distractionLevel,
    @JsonKey(name: 'estimated_calories') int? estimatedCalories,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$FoodLogModelImplCopyWithImpl<$Res>
    extends _$FoodLogModelCopyWithImpl<$Res, _$FoodLogModelImpl>
    implements _$$FoodLogModelImplCopyWith<$Res> {
  __$$FoodLogModelImplCopyWithImpl(
    _$FoodLogModelImpl _value,
    $Res Function(_$FoodLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FoodLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? mealType = null,
    Object? timestamp = null,
    Object? description = null,
    Object? portion = null,
    Object? hungerLevel = freezed,
    Object? satisfactionLevel = freezed,
    Object? eatingSpeed = freezed,
    Object? emotionalState = freezed,
    Object? location = freezed,
    Object? socialContext = freezed,
    Object? distractionLevel = freezed,
    Object? estimatedCalories = freezed,
    Object? voiceTranscript = freezed,
    Object? sentimentScore = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$FoodLogModelImpl(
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
        mealType: null == mealType
            ? _value.mealType
            : mealType // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        portion: null == portion
            ? _value.portion
            : portion // ignore: cast_nullable_to_non_nullable
                  as String,
        hungerLevel: freezed == hungerLevel
            ? _value.hungerLevel
            : hungerLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        satisfactionLevel: freezed == satisfactionLevel
            ? _value.satisfactionLevel
            : satisfactionLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        eatingSpeed: freezed == eatingSpeed
            ? _value.eatingSpeed
            : eatingSpeed // ignore: cast_nullable_to_non_nullable
                  as String?,
        emotionalState: freezed == emotionalState
            ? _value.emotionalState
            : emotionalState // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        socialContext: freezed == socialContext
            ? _value.socialContext
            : socialContext // ignore: cast_nullable_to_non_nullable
                  as String?,
        distractionLevel: freezed == distractionLevel
            ? _value.distractionLevel
            : distractionLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        estimatedCalories: freezed == estimatedCalories
            ? _value.estimatedCalories
            : estimatedCalories // ignore: cast_nullable_to_non_nullable
                  as int?,
        voiceTranscript: freezed == voiceTranscript
            ? _value.voiceTranscript
            : voiceTranscript // ignore: cast_nullable_to_non_nullable
                  as String?,
        sentimentScore: freezed == sentimentScore
            ? _value.sentimentScore
            : sentimentScore // ignore: cast_nullable_to_non_nullable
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
class _$FoodLogModelImpl implements _FoodLogModel {
  const _$FoodLogModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_id') required this.habitId,
    @JsonKey(name: 'meal_type') required this.mealType,
    required this.timestamp,
    required this.description,
    required this.portion,
    @JsonKey(name: 'hunger_level') this.hungerLevel,
    @JsonKey(name: 'satisfaction_level') this.satisfactionLevel,
    @JsonKey(name: 'eating_speed') this.eatingSpeed,
    @JsonKey(name: 'emotional_state') this.emotionalState,
    this.location,
    @JsonKey(name: 'social_context') this.socialContext,
    @JsonKey(name: 'distraction_level') this.distractionLevel,
    @JsonKey(name: 'estimated_calories') this.estimatedCalories,
    @JsonKey(name: 'voice_transcript') this.voiceTranscript,
    @JsonKey(name: 'sentiment_score') this.sentimentScore,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$FoodLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodLogModelImplFromJson(json);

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
  @JsonKey(name: 'meal_type')
  final String mealType;
  // breakfast, lunch, dinner, snack
  @override
  final DateTime timestamp;
  @override
  final String description;
  @override
  final String portion;
  // small, medium, large
  // AI Training fields
  @override
  @JsonKey(name: 'hunger_level')
  final int? hungerLevel;
  // 1-10 before eating
  @override
  @JsonKey(name: 'satisfaction_level')
  final int? satisfactionLevel;
  // 1-10 after eating
  @override
  @JsonKey(name: 'eating_speed')
  final String? eatingSpeed;
  // slow, moderate, fast
  @override
  @JsonKey(name: 'emotional_state')
  final String? emotionalState;
  // stressed, happy, neutral, sad
  @override
  final String? location;
  // home, restaurant, work, car
  @override
  @JsonKey(name: 'social_context')
  final String? socialContext;
  // alone, family, friends, business
  @override
  @JsonKey(name: 'distraction_level')
  final int? distractionLevel;
  // 1-5 (phone/TV while eating)
  // Nutrition (optional)
  @override
  @JsonKey(name: 'estimated_calories')
  final int? estimatedCalories;
  // Voice & context
  @override
  @JsonKey(name: 'voice_transcript')
  final String? voiceTranscript;
  @override
  @JsonKey(name: 'sentiment_score')
  final double? sentimentScore;
  // -1.0 to 1.0
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'FoodLogModel(id: $id, userId: $userId, habitId: $habitId, mealType: $mealType, timestamp: $timestamp, description: $description, portion: $portion, hungerLevel: $hungerLevel, satisfactionLevel: $satisfactionLevel, eatingSpeed: $eatingSpeed, emotionalState: $emotionalState, location: $location, socialContext: $socialContext, distractionLevel: $distractionLevel, estimatedCalories: $estimatedCalories, voiceTranscript: $voiceTranscript, sentimentScore: $sentimentScore, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.portion, portion) || other.portion == portion) &&
            (identical(other.hungerLevel, hungerLevel) ||
                other.hungerLevel == hungerLevel) &&
            (identical(other.satisfactionLevel, satisfactionLevel) ||
                other.satisfactionLevel == satisfactionLevel) &&
            (identical(other.eatingSpeed, eatingSpeed) ||
                other.eatingSpeed == eatingSpeed) &&
            (identical(other.emotionalState, emotionalState) ||
                other.emotionalState == emotionalState) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.socialContext, socialContext) ||
                other.socialContext == socialContext) &&
            (identical(other.distractionLevel, distractionLevel) ||
                other.distractionLevel == distractionLevel) &&
            (identical(other.estimatedCalories, estimatedCalories) ||
                other.estimatedCalories == estimatedCalories) &&
            (identical(other.voiceTranscript, voiceTranscript) ||
                other.voiceTranscript == voiceTranscript) &&
            (identical(other.sentimentScore, sentimentScore) ||
                other.sentimentScore == sentimentScore) &&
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
    mealType,
    timestamp,
    description,
    portion,
    hungerLevel,
    satisfactionLevel,
    eatingSpeed,
    emotionalState,
    location,
    socialContext,
    distractionLevel,
    estimatedCalories,
    voiceTranscript,
    sentimentScore,
    createdAt,
  );

  /// Create a copy of FoodLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodLogModelImplCopyWith<_$FoodLogModelImpl> get copyWith =>
      __$$FoodLogModelImplCopyWithImpl<_$FoodLogModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodLogModelImplToJson(this);
  }
}

abstract class _FoodLogModel implements FoodLogModel {
  const factory _FoodLogModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_id') required final String habitId,
    @JsonKey(name: 'meal_type') required final String mealType,
    required final DateTime timestamp,
    required final String description,
    required final String portion,
    @JsonKey(name: 'hunger_level') final int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') final int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') final String? eatingSpeed,
    @JsonKey(name: 'emotional_state') final String? emotionalState,
    final String? location,
    @JsonKey(name: 'social_context') final String? socialContext,
    @JsonKey(name: 'distraction_level') final int? distractionLevel,
    @JsonKey(name: 'estimated_calories') final int? estimatedCalories,
    @JsonKey(name: 'voice_transcript') final String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') final double? sentimentScore,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$FoodLogModelImpl;

  factory _FoodLogModel.fromJson(Map<String, dynamic> json) =
      _$FoodLogModelImpl.fromJson;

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
  @JsonKey(name: 'meal_type')
  String get mealType; // breakfast, lunch, dinner, snack
  @override
  DateTime get timestamp;
  @override
  String get description;
  @override
  String get portion; // small, medium, large
  // AI Training fields
  @override
  @JsonKey(name: 'hunger_level')
  int? get hungerLevel; // 1-10 before eating
  @override
  @JsonKey(name: 'satisfaction_level')
  int? get satisfactionLevel; // 1-10 after eating
  @override
  @JsonKey(name: 'eating_speed')
  String? get eatingSpeed; // slow, moderate, fast
  @override
  @JsonKey(name: 'emotional_state')
  String? get emotionalState; // stressed, happy, neutral, sad
  @override
  String? get location; // home, restaurant, work, car
  @override
  @JsonKey(name: 'social_context')
  String? get socialContext; // alone, family, friends, business
  @override
  @JsonKey(name: 'distraction_level')
  int? get distractionLevel; // 1-5 (phone/TV while eating)
  // Nutrition (optional)
  @override
  @JsonKey(name: 'estimated_calories')
  int? get estimatedCalories; // Voice & context
  @override
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript;
  @override
  @JsonKey(name: 'sentiment_score')
  double? get sentimentScore; // -1.0 to 1.0
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of FoodLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodLogModelImplCopyWith<_$FoodLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateFoodLogDto _$CreateFoodLogDtoFromJson(Map<String, dynamic> json) {
  return _CreateFoodLogDto.fromJson(json);
}

/// @nodoc
mixin _$CreateFoodLogDto {
  @JsonKey(name: 'meal_type')
  String get mealType => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get portion => throw _privateConstructorUsedError;
  @JsonKey(name: 'hunger_level')
  int? get hungerLevel => throw _privateConstructorUsedError;
  @JsonKey(name: 'satisfaction_level')
  int? get satisfactionLevel => throw _privateConstructorUsedError;
  @JsonKey(name: 'eating_speed')
  String? get eatingSpeed => throw _privateConstructorUsedError;
  @JsonKey(name: 'emotional_state')
  String? get emotionalState => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'social_context')
  String? get socialContext => throw _privateConstructorUsedError;
  @JsonKey(name: 'distraction_level')
  int? get distractionLevel => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimated_calories')
  int? get estimatedCalories => throw _privateConstructorUsedError;

  /// Serializes this CreateFoodLogDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateFoodLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateFoodLogDtoCopyWith<CreateFoodLogDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateFoodLogDtoCopyWith<$Res> {
  factory $CreateFoodLogDtoCopyWith(
    CreateFoodLogDto value,
    $Res Function(CreateFoodLogDto) then,
  ) = _$CreateFoodLogDtoCopyWithImpl<$Res, CreateFoodLogDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'meal_type') String mealType,
    String description,
    String portion,
    @JsonKey(name: 'hunger_level') int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') String? eatingSpeed,
    @JsonKey(name: 'emotional_state') String? emotionalState,
    String? location,
    @JsonKey(name: 'social_context') String? socialContext,
    @JsonKey(name: 'distraction_level') int? distractionLevel,
    @JsonKey(name: 'estimated_calories') int? estimatedCalories,
  });
}

/// @nodoc
class _$CreateFoodLogDtoCopyWithImpl<$Res, $Val extends CreateFoodLogDto>
    implements $CreateFoodLogDtoCopyWith<$Res> {
  _$CreateFoodLogDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateFoodLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealType = null,
    Object? description = null,
    Object? portion = null,
    Object? hungerLevel = freezed,
    Object? satisfactionLevel = freezed,
    Object? eatingSpeed = freezed,
    Object? emotionalState = freezed,
    Object? location = freezed,
    Object? socialContext = freezed,
    Object? distractionLevel = freezed,
    Object? estimatedCalories = freezed,
  }) {
    return _then(
      _value.copyWith(
            mealType: null == mealType
                ? _value.mealType
                : mealType // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            portion: null == portion
                ? _value.portion
                : portion // ignore: cast_nullable_to_non_nullable
                      as String,
            hungerLevel: freezed == hungerLevel
                ? _value.hungerLevel
                : hungerLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            satisfactionLevel: freezed == satisfactionLevel
                ? _value.satisfactionLevel
                : satisfactionLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            eatingSpeed: freezed == eatingSpeed
                ? _value.eatingSpeed
                : eatingSpeed // ignore: cast_nullable_to_non_nullable
                      as String?,
            emotionalState: freezed == emotionalState
                ? _value.emotionalState
                : emotionalState // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            socialContext: freezed == socialContext
                ? _value.socialContext
                : socialContext // ignore: cast_nullable_to_non_nullable
                      as String?,
            distractionLevel: freezed == distractionLevel
                ? _value.distractionLevel
                : distractionLevel // ignore: cast_nullable_to_non_nullable
                      as int?,
            estimatedCalories: freezed == estimatedCalories
                ? _value.estimatedCalories
                : estimatedCalories // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateFoodLogDtoImplCopyWith<$Res>
    implements $CreateFoodLogDtoCopyWith<$Res> {
  factory _$$CreateFoodLogDtoImplCopyWith(
    _$CreateFoodLogDtoImpl value,
    $Res Function(_$CreateFoodLogDtoImpl) then,
  ) = __$$CreateFoodLogDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'meal_type') String mealType,
    String description,
    String portion,
    @JsonKey(name: 'hunger_level') int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') String? eatingSpeed,
    @JsonKey(name: 'emotional_state') String? emotionalState,
    String? location,
    @JsonKey(name: 'social_context') String? socialContext,
    @JsonKey(name: 'distraction_level') int? distractionLevel,
    @JsonKey(name: 'estimated_calories') int? estimatedCalories,
  });
}

/// @nodoc
class __$$CreateFoodLogDtoImplCopyWithImpl<$Res>
    extends _$CreateFoodLogDtoCopyWithImpl<$Res, _$CreateFoodLogDtoImpl>
    implements _$$CreateFoodLogDtoImplCopyWith<$Res> {
  __$$CreateFoodLogDtoImplCopyWithImpl(
    _$CreateFoodLogDtoImpl _value,
    $Res Function(_$CreateFoodLogDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateFoodLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealType = null,
    Object? description = null,
    Object? portion = null,
    Object? hungerLevel = freezed,
    Object? satisfactionLevel = freezed,
    Object? eatingSpeed = freezed,
    Object? emotionalState = freezed,
    Object? location = freezed,
    Object? socialContext = freezed,
    Object? distractionLevel = freezed,
    Object? estimatedCalories = freezed,
  }) {
    return _then(
      _$CreateFoodLogDtoImpl(
        mealType: null == mealType
            ? _value.mealType
            : mealType // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        portion: null == portion
            ? _value.portion
            : portion // ignore: cast_nullable_to_non_nullable
                  as String,
        hungerLevel: freezed == hungerLevel
            ? _value.hungerLevel
            : hungerLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        satisfactionLevel: freezed == satisfactionLevel
            ? _value.satisfactionLevel
            : satisfactionLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        eatingSpeed: freezed == eatingSpeed
            ? _value.eatingSpeed
            : eatingSpeed // ignore: cast_nullable_to_non_nullable
                  as String?,
        emotionalState: freezed == emotionalState
            ? _value.emotionalState
            : emotionalState // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        socialContext: freezed == socialContext
            ? _value.socialContext
            : socialContext // ignore: cast_nullable_to_non_nullable
                  as String?,
        distractionLevel: freezed == distractionLevel
            ? _value.distractionLevel
            : distractionLevel // ignore: cast_nullable_to_non_nullable
                  as int?,
        estimatedCalories: freezed == estimatedCalories
            ? _value.estimatedCalories
            : estimatedCalories // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateFoodLogDtoImpl implements _CreateFoodLogDto {
  const _$CreateFoodLogDtoImpl({
    @JsonKey(name: 'meal_type') required this.mealType,
    required this.description,
    this.portion = 'medium',
    @JsonKey(name: 'hunger_level') this.hungerLevel,
    @JsonKey(name: 'satisfaction_level') this.satisfactionLevel,
    @JsonKey(name: 'eating_speed') this.eatingSpeed,
    @JsonKey(name: 'emotional_state') this.emotionalState,
    this.location,
    @JsonKey(name: 'social_context') this.socialContext,
    @JsonKey(name: 'distraction_level') this.distractionLevel,
    @JsonKey(name: 'estimated_calories') this.estimatedCalories,
  });

  factory _$CreateFoodLogDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateFoodLogDtoImplFromJson(json);

  @override
  @JsonKey(name: 'meal_type')
  final String mealType;
  @override
  final String description;
  @override
  @JsonKey()
  final String portion;
  @override
  @JsonKey(name: 'hunger_level')
  final int? hungerLevel;
  @override
  @JsonKey(name: 'satisfaction_level')
  final int? satisfactionLevel;
  @override
  @JsonKey(name: 'eating_speed')
  final String? eatingSpeed;
  @override
  @JsonKey(name: 'emotional_state')
  final String? emotionalState;
  @override
  final String? location;
  @override
  @JsonKey(name: 'social_context')
  final String? socialContext;
  @override
  @JsonKey(name: 'distraction_level')
  final int? distractionLevel;
  @override
  @JsonKey(name: 'estimated_calories')
  final int? estimatedCalories;

  @override
  String toString() {
    return 'CreateFoodLogDto(mealType: $mealType, description: $description, portion: $portion, hungerLevel: $hungerLevel, satisfactionLevel: $satisfactionLevel, eatingSpeed: $eatingSpeed, emotionalState: $emotionalState, location: $location, socialContext: $socialContext, distractionLevel: $distractionLevel, estimatedCalories: $estimatedCalories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateFoodLogDtoImpl &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.portion, portion) || other.portion == portion) &&
            (identical(other.hungerLevel, hungerLevel) ||
                other.hungerLevel == hungerLevel) &&
            (identical(other.satisfactionLevel, satisfactionLevel) ||
                other.satisfactionLevel == satisfactionLevel) &&
            (identical(other.eatingSpeed, eatingSpeed) ||
                other.eatingSpeed == eatingSpeed) &&
            (identical(other.emotionalState, emotionalState) ||
                other.emotionalState == emotionalState) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.socialContext, socialContext) ||
                other.socialContext == socialContext) &&
            (identical(other.distractionLevel, distractionLevel) ||
                other.distractionLevel == distractionLevel) &&
            (identical(other.estimatedCalories, estimatedCalories) ||
                other.estimatedCalories == estimatedCalories));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    mealType,
    description,
    portion,
    hungerLevel,
    satisfactionLevel,
    eatingSpeed,
    emotionalState,
    location,
    socialContext,
    distractionLevel,
    estimatedCalories,
  );

  /// Create a copy of CreateFoodLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateFoodLogDtoImplCopyWith<_$CreateFoodLogDtoImpl> get copyWith =>
      __$$CreateFoodLogDtoImplCopyWithImpl<_$CreateFoodLogDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateFoodLogDtoImplToJson(this);
  }
}

abstract class _CreateFoodLogDto implements CreateFoodLogDto {
  const factory _CreateFoodLogDto({
    @JsonKey(name: 'meal_type') required final String mealType,
    required final String description,
    final String portion,
    @JsonKey(name: 'hunger_level') final int? hungerLevel,
    @JsonKey(name: 'satisfaction_level') final int? satisfactionLevel,
    @JsonKey(name: 'eating_speed') final String? eatingSpeed,
    @JsonKey(name: 'emotional_state') final String? emotionalState,
    final String? location,
    @JsonKey(name: 'social_context') final String? socialContext,
    @JsonKey(name: 'distraction_level') final int? distractionLevel,
    @JsonKey(name: 'estimated_calories') final int? estimatedCalories,
  }) = _$CreateFoodLogDtoImpl;

  factory _CreateFoodLogDto.fromJson(Map<String, dynamic> json) =
      _$CreateFoodLogDtoImpl.fromJson;

  @override
  @JsonKey(name: 'meal_type')
  String get mealType;
  @override
  String get description;
  @override
  String get portion;
  @override
  @JsonKey(name: 'hunger_level')
  int? get hungerLevel;
  @override
  @JsonKey(name: 'satisfaction_level')
  int? get satisfactionLevel;
  @override
  @JsonKey(name: 'eating_speed')
  String? get eatingSpeed;
  @override
  @JsonKey(name: 'emotional_state')
  String? get emotionalState;
  @override
  String? get location;
  @override
  @JsonKey(name: 'social_context')
  String? get socialContext;
  @override
  @JsonKey(name: 'distraction_level')
  int? get distractionLevel;
  @override
  @JsonKey(name: 'estimated_calories')
  int? get estimatedCalories;

  /// Create a copy of CreateFoodLogDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateFoodLogDtoImplCopyWith<_$CreateFoodLogDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
