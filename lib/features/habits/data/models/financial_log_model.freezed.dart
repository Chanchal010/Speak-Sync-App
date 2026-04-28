// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'financial_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinancialLogModel _$FinancialLogModelFromJson(Map<String, dynamic> json) {
  return _FinancialLogModel.fromJson(json);
}

/// @nodoc
mixin _$FinancialLogModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'habit_id')
  String get habitId => throw _privateConstructorUsedError; // Core fields
  @JsonKey(name: 'transaction_type')
  String get transactionType => throw _privateConstructorUsedError; // expense, income, savings
  double get amount => throw _privateConstructorUsedError;
  String get category =>
      throw _privateConstructorUsedError; // Groceries, Impulse Buy, Fixed Bill, etc
  @JsonKey(name: 'time_of_purchase')
  DateTime get timeOfPurchase => throw _privateConstructorUsedError;
  String get description =>
      throw _privateConstructorUsedError; // Behavioral analysis (CRUCIAL for AI)
  @JsonKey(name: 'necessity_score')
  int? get necessityScore => throw _privateConstructorUsedError; // 1-5 (need vs want) - CRUCIAL
  @JsonKey(name: 'associated_mood')
  String? get associatedMood => throw _privateConstructorUsedError; // Stressed, Happy, Neutral
  // Context
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method')
  String? get paymentMethod => throw _privateConstructorUsedError; // card, cash, digital
  @JsonKey(name: 'planned_purchase')
  bool? get plannedPurchase => throw _privateConstructorUsedError; // Savings tracking
  @JsonKey(name: 'savings_allocation')
  double? get savingsAllocation => throw _privateConstructorUsedError; // Percentage of income to savings
  @JsonKey(name: 'budget_category')
  String? get budgetCategory => throw _privateConstructorUsedError;
  @JsonKey(name: 'over_budget')
  bool? get overBudget => throw _privateConstructorUsedError; // Voice & sentiment
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript => throw _privateConstructorUsedError;
  @JsonKey(name: 'sentiment_score')
  double? get sentimentScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this FinancialLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinancialLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialLogModelCopyWith<FinancialLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialLogModelCopyWith<$Res> {
  factory $FinancialLogModelCopyWith(
    FinancialLogModel value,
    $Res Function(FinancialLogModel) then,
  ) = _$FinancialLogModelCopyWithImpl<$Res, FinancialLogModel>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'transaction_type') String transactionType,
    double amount,
    String category,
    @JsonKey(name: 'time_of_purchase') DateTime timeOfPurchase,
    String description,
    @JsonKey(name: 'necessity_score') int? necessityScore,
    @JsonKey(name: 'associated_mood') String? associatedMood,
    String? location,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'planned_purchase') bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') double? savingsAllocation,
    @JsonKey(name: 'budget_category') String? budgetCategory,
    @JsonKey(name: 'over_budget') bool? overBudget,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$FinancialLogModelCopyWithImpl<$Res, $Val extends FinancialLogModel>
    implements $FinancialLogModelCopyWith<$Res> {
  _$FinancialLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinancialLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? transactionType = null,
    Object? amount = null,
    Object? category = null,
    Object? timeOfPurchase = null,
    Object? description = null,
    Object? necessityScore = freezed,
    Object? associatedMood = freezed,
    Object? location = freezed,
    Object? paymentMethod = freezed,
    Object? plannedPurchase = freezed,
    Object? savingsAllocation = freezed,
    Object? budgetCategory = freezed,
    Object? overBudget = freezed,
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
            transactionType: null == transactionType
                ? _value.transactionType
                : transactionType // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            timeOfPurchase: null == timeOfPurchase
                ? _value.timeOfPurchase
                : timeOfPurchase // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            necessityScore: freezed == necessityScore
                ? _value.necessityScore
                : necessityScore // ignore: cast_nullable_to_non_nullable
                      as int?,
            associatedMood: freezed == associatedMood
                ? _value.associatedMood
                : associatedMood // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            plannedPurchase: freezed == plannedPurchase
                ? _value.plannedPurchase
                : plannedPurchase // ignore: cast_nullable_to_non_nullable
                      as bool?,
            savingsAllocation: freezed == savingsAllocation
                ? _value.savingsAllocation
                : savingsAllocation // ignore: cast_nullable_to_non_nullable
                      as double?,
            budgetCategory: freezed == budgetCategory
                ? _value.budgetCategory
                : budgetCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            overBudget: freezed == overBudget
                ? _value.overBudget
                : overBudget // ignore: cast_nullable_to_non_nullable
                      as bool?,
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
abstract class _$$FinancialLogModelImplCopyWith<$Res>
    implements $FinancialLogModelCopyWith<$Res> {
  factory _$$FinancialLogModelImplCopyWith(
    _$FinancialLogModelImpl value,
    $Res Function(_$FinancialLogModelImpl) then,
  ) = __$$FinancialLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'habit_id') String habitId,
    @JsonKey(name: 'transaction_type') String transactionType,
    double amount,
    String category,
    @JsonKey(name: 'time_of_purchase') DateTime timeOfPurchase,
    String description,
    @JsonKey(name: 'necessity_score') int? necessityScore,
    @JsonKey(name: 'associated_mood') String? associatedMood,
    String? location,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'planned_purchase') bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') double? savingsAllocation,
    @JsonKey(name: 'budget_category') String? budgetCategory,
    @JsonKey(name: 'over_budget') bool? overBudget,
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$FinancialLogModelImplCopyWithImpl<$Res>
    extends _$FinancialLogModelCopyWithImpl<$Res, _$FinancialLogModelImpl>
    implements _$$FinancialLogModelImplCopyWith<$Res> {
  __$$FinancialLogModelImplCopyWithImpl(
    _$FinancialLogModelImpl _value,
    $Res Function(_$FinancialLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinancialLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitId = null,
    Object? transactionType = null,
    Object? amount = null,
    Object? category = null,
    Object? timeOfPurchase = null,
    Object? description = null,
    Object? necessityScore = freezed,
    Object? associatedMood = freezed,
    Object? location = freezed,
    Object? paymentMethod = freezed,
    Object? plannedPurchase = freezed,
    Object? savingsAllocation = freezed,
    Object? budgetCategory = freezed,
    Object? overBudget = freezed,
    Object? voiceTranscript = freezed,
    Object? sentimentScore = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$FinancialLogModelImpl(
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
        transactionType: null == transactionType
            ? _value.transactionType
            : transactionType // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        timeOfPurchase: null == timeOfPurchase
            ? _value.timeOfPurchase
            : timeOfPurchase // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        necessityScore: freezed == necessityScore
            ? _value.necessityScore
            : necessityScore // ignore: cast_nullable_to_non_nullable
                  as int?,
        associatedMood: freezed == associatedMood
            ? _value.associatedMood
            : associatedMood // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        plannedPurchase: freezed == plannedPurchase
            ? _value.plannedPurchase
            : plannedPurchase // ignore: cast_nullable_to_non_nullable
                  as bool?,
        savingsAllocation: freezed == savingsAllocation
            ? _value.savingsAllocation
            : savingsAllocation // ignore: cast_nullable_to_non_nullable
                  as double?,
        budgetCategory: freezed == budgetCategory
            ? _value.budgetCategory
            : budgetCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        overBudget: freezed == overBudget
            ? _value.overBudget
            : overBudget // ignore: cast_nullable_to_non_nullable
                  as bool?,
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
class _$FinancialLogModelImpl implements _FinancialLogModel {
  const _$FinancialLogModelImpl({
    @JsonKey(name: '_id') required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'habit_id') required this.habitId,
    @JsonKey(name: 'transaction_type') required this.transactionType,
    required this.amount,
    required this.category,
    @JsonKey(name: 'time_of_purchase') required this.timeOfPurchase,
    required this.description,
    @JsonKey(name: 'necessity_score') this.necessityScore,
    @JsonKey(name: 'associated_mood') this.associatedMood,
    this.location,
    @JsonKey(name: 'payment_method') this.paymentMethod,
    @JsonKey(name: 'planned_purchase') this.plannedPurchase,
    @JsonKey(name: 'savings_allocation') this.savingsAllocation,
    @JsonKey(name: 'budget_category') this.budgetCategory,
    @JsonKey(name: 'over_budget') this.overBudget,
    @JsonKey(name: 'voice_transcript') this.voiceTranscript,
    @JsonKey(name: 'sentiment_score') this.sentimentScore,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$FinancialLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialLogModelImplFromJson(json);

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
  @JsonKey(name: 'transaction_type')
  final String transactionType;
  // expense, income, savings
  @override
  final double amount;
  @override
  final String category;
  // Groceries, Impulse Buy, Fixed Bill, etc
  @override
  @JsonKey(name: 'time_of_purchase')
  final DateTime timeOfPurchase;
  @override
  final String description;
  // Behavioral analysis (CRUCIAL for AI)
  @override
  @JsonKey(name: 'necessity_score')
  final int? necessityScore;
  // 1-5 (need vs want) - CRUCIAL
  @override
  @JsonKey(name: 'associated_mood')
  final String? associatedMood;
  // Stressed, Happy, Neutral
  // Context
  @override
  final String? location;
  @override
  @JsonKey(name: 'payment_method')
  final String? paymentMethod;
  // card, cash, digital
  @override
  @JsonKey(name: 'planned_purchase')
  final bool? plannedPurchase;
  // Savings tracking
  @override
  @JsonKey(name: 'savings_allocation')
  final double? savingsAllocation;
  // Percentage of income to savings
  @override
  @JsonKey(name: 'budget_category')
  final String? budgetCategory;
  @override
  @JsonKey(name: 'over_budget')
  final bool? overBudget;
  // Voice & sentiment
  @override
  @JsonKey(name: 'voice_transcript')
  final String? voiceTranscript;
  @override
  @JsonKey(name: 'sentiment_score')
  final double? sentimentScore;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'FinancialLogModel(id: $id, userId: $userId, habitId: $habitId, transactionType: $transactionType, amount: $amount, category: $category, timeOfPurchase: $timeOfPurchase, description: $description, necessityScore: $necessityScore, associatedMood: $associatedMood, location: $location, paymentMethod: $paymentMethod, plannedPurchase: $plannedPurchase, savingsAllocation: $savingsAllocation, budgetCategory: $budgetCategory, overBudget: $overBudget, voiceTranscript: $voiceTranscript, sentimentScore: $sentimentScore, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.timeOfPurchase, timeOfPurchase) ||
                other.timeOfPurchase == timeOfPurchase) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.necessityScore, necessityScore) ||
                other.necessityScore == necessityScore) &&
            (identical(other.associatedMood, associatedMood) ||
                other.associatedMood == associatedMood) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.plannedPurchase, plannedPurchase) ||
                other.plannedPurchase == plannedPurchase) &&
            (identical(other.savingsAllocation, savingsAllocation) ||
                other.savingsAllocation == savingsAllocation) &&
            (identical(other.budgetCategory, budgetCategory) ||
                other.budgetCategory == budgetCategory) &&
            (identical(other.overBudget, overBudget) ||
                other.overBudget == overBudget) &&
            (identical(other.voiceTranscript, voiceTranscript) ||
                other.voiceTranscript == voiceTranscript) &&
            (identical(other.sentimentScore, sentimentScore) ||
                other.sentimentScore == sentimentScore) &&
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
    transactionType,
    amount,
    category,
    timeOfPurchase,
    description,
    necessityScore,
    associatedMood,
    location,
    paymentMethod,
    plannedPurchase,
    savingsAllocation,
    budgetCategory,
    overBudget,
    voiceTranscript,
    sentimentScore,
    createdAt,
  ]);

  /// Create a copy of FinancialLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialLogModelImplCopyWith<_$FinancialLogModelImpl> get copyWith =>
      __$$FinancialLogModelImplCopyWithImpl<_$FinancialLogModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialLogModelImplToJson(this);
  }
}

abstract class _FinancialLogModel implements FinancialLogModel {
  const factory _FinancialLogModel({
    @JsonKey(name: '_id') required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'habit_id') required final String habitId,
    @JsonKey(name: 'transaction_type') required final String transactionType,
    required final double amount,
    required final String category,
    @JsonKey(name: 'time_of_purchase') required final DateTime timeOfPurchase,
    required final String description,
    @JsonKey(name: 'necessity_score') final int? necessityScore,
    @JsonKey(name: 'associated_mood') final String? associatedMood,
    final String? location,
    @JsonKey(name: 'payment_method') final String? paymentMethod,
    @JsonKey(name: 'planned_purchase') final bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') final double? savingsAllocation,
    @JsonKey(name: 'budget_category') final String? budgetCategory,
    @JsonKey(name: 'over_budget') final bool? overBudget,
    @JsonKey(name: 'voice_transcript') final String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') final double? sentimentScore,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$FinancialLogModelImpl;

  factory _FinancialLogModel.fromJson(Map<String, dynamic> json) =
      _$FinancialLogModelImpl.fromJson;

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
  @JsonKey(name: 'transaction_type')
  String get transactionType; // expense, income, savings
  @override
  double get amount;
  @override
  String get category; // Groceries, Impulse Buy, Fixed Bill, etc
  @override
  @JsonKey(name: 'time_of_purchase')
  DateTime get timeOfPurchase;
  @override
  String get description; // Behavioral analysis (CRUCIAL for AI)
  @override
  @JsonKey(name: 'necessity_score')
  int? get necessityScore; // 1-5 (need vs want) - CRUCIAL
  @override
  @JsonKey(name: 'associated_mood')
  String? get associatedMood; // Stressed, Happy, Neutral
  // Context
  @override
  String? get location;
  @override
  @JsonKey(name: 'payment_method')
  String? get paymentMethod; // card, cash, digital
  @override
  @JsonKey(name: 'planned_purchase')
  bool? get plannedPurchase; // Savings tracking
  @override
  @JsonKey(name: 'savings_allocation')
  double? get savingsAllocation; // Percentage of income to savings
  @override
  @JsonKey(name: 'budget_category')
  String? get budgetCategory;
  @override
  @JsonKey(name: 'over_budget')
  bool? get overBudget; // Voice & sentiment
  @override
  @JsonKey(name: 'voice_transcript')
  String? get voiceTranscript;
  @override
  @JsonKey(name: 'sentiment_score')
  double? get sentimentScore;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of FinancialLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialLogModelImplCopyWith<_$FinancialLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateFinancialLogDto _$CreateFinancialLogDtoFromJson(
  Map<String, dynamic> json,
) {
  return _CreateFinancialLogDto.fromJson(json);
}

/// @nodoc
mixin _$CreateFinancialLogDto {
  @JsonKey(name: 'transaction_type')
  String get transactionType => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'necessity_score')
  int? get necessityScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'associated_mood')
  String? get associatedMood => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method')
  String? get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'planned_purchase')
  bool? get plannedPurchase => throw _privateConstructorUsedError;
  @JsonKey(name: 'savings_allocation')
  double? get savingsAllocation => throw _privateConstructorUsedError;
  @JsonKey(name: 'budget_category')
  String? get budgetCategory => throw _privateConstructorUsedError;
  @JsonKey(name: 'over_budget')
  bool? get overBudget => throw _privateConstructorUsedError;

  /// Serializes this CreateFinancialLogDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateFinancialLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateFinancialLogDtoCopyWith<CreateFinancialLogDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateFinancialLogDtoCopyWith<$Res> {
  factory $CreateFinancialLogDtoCopyWith(
    CreateFinancialLogDto value,
    $Res Function(CreateFinancialLogDto) then,
  ) = _$CreateFinancialLogDtoCopyWithImpl<$Res, CreateFinancialLogDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'transaction_type') String transactionType,
    double amount,
    String category,
    String description,
    @JsonKey(name: 'necessity_score') int? necessityScore,
    @JsonKey(name: 'associated_mood') String? associatedMood,
    String? location,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'planned_purchase') bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') double? savingsAllocation,
    @JsonKey(name: 'budget_category') String? budgetCategory,
    @JsonKey(name: 'over_budget') bool? overBudget,
  });
}

/// @nodoc
class _$CreateFinancialLogDtoCopyWithImpl<
  $Res,
  $Val extends CreateFinancialLogDto
>
    implements $CreateFinancialLogDtoCopyWith<$Res> {
  _$CreateFinancialLogDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateFinancialLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionType = null,
    Object? amount = null,
    Object? category = null,
    Object? description = null,
    Object? necessityScore = freezed,
    Object? associatedMood = freezed,
    Object? location = freezed,
    Object? paymentMethod = freezed,
    Object? plannedPurchase = freezed,
    Object? savingsAllocation = freezed,
    Object? budgetCategory = freezed,
    Object? overBudget = freezed,
  }) {
    return _then(
      _value.copyWith(
            transactionType: null == transactionType
                ? _value.transactionType
                : transactionType // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            necessityScore: freezed == necessityScore
                ? _value.necessityScore
                : necessityScore // ignore: cast_nullable_to_non_nullable
                      as int?,
            associatedMood: freezed == associatedMood
                ? _value.associatedMood
                : associatedMood // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            plannedPurchase: freezed == plannedPurchase
                ? _value.plannedPurchase
                : plannedPurchase // ignore: cast_nullable_to_non_nullable
                      as bool?,
            savingsAllocation: freezed == savingsAllocation
                ? _value.savingsAllocation
                : savingsAllocation // ignore: cast_nullable_to_non_nullable
                      as double?,
            budgetCategory: freezed == budgetCategory
                ? _value.budgetCategory
                : budgetCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            overBudget: freezed == overBudget
                ? _value.overBudget
                : overBudget // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateFinancialLogDtoImplCopyWith<$Res>
    implements $CreateFinancialLogDtoCopyWith<$Res> {
  factory _$$CreateFinancialLogDtoImplCopyWith(
    _$CreateFinancialLogDtoImpl value,
    $Res Function(_$CreateFinancialLogDtoImpl) then,
  ) = __$$CreateFinancialLogDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'transaction_type') String transactionType,
    double amount,
    String category,
    String description,
    @JsonKey(name: 'necessity_score') int? necessityScore,
    @JsonKey(name: 'associated_mood') String? associatedMood,
    String? location,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'planned_purchase') bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') double? savingsAllocation,
    @JsonKey(name: 'budget_category') String? budgetCategory,
    @JsonKey(name: 'over_budget') bool? overBudget,
  });
}

/// @nodoc
class __$$CreateFinancialLogDtoImplCopyWithImpl<$Res>
    extends
        _$CreateFinancialLogDtoCopyWithImpl<$Res, _$CreateFinancialLogDtoImpl>
    implements _$$CreateFinancialLogDtoImplCopyWith<$Res> {
  __$$CreateFinancialLogDtoImplCopyWithImpl(
    _$CreateFinancialLogDtoImpl _value,
    $Res Function(_$CreateFinancialLogDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateFinancialLogDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionType = null,
    Object? amount = null,
    Object? category = null,
    Object? description = null,
    Object? necessityScore = freezed,
    Object? associatedMood = freezed,
    Object? location = freezed,
    Object? paymentMethod = freezed,
    Object? plannedPurchase = freezed,
    Object? savingsAllocation = freezed,
    Object? budgetCategory = freezed,
    Object? overBudget = freezed,
  }) {
    return _then(
      _$CreateFinancialLogDtoImpl(
        transactionType: null == transactionType
            ? _value.transactionType
            : transactionType // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        necessityScore: freezed == necessityScore
            ? _value.necessityScore
            : necessityScore // ignore: cast_nullable_to_non_nullable
                  as int?,
        associatedMood: freezed == associatedMood
            ? _value.associatedMood
            : associatedMood // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        plannedPurchase: freezed == plannedPurchase
            ? _value.plannedPurchase
            : plannedPurchase // ignore: cast_nullable_to_non_nullable
                  as bool?,
        savingsAllocation: freezed == savingsAllocation
            ? _value.savingsAllocation
            : savingsAllocation // ignore: cast_nullable_to_non_nullable
                  as double?,
        budgetCategory: freezed == budgetCategory
            ? _value.budgetCategory
            : budgetCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        overBudget: freezed == overBudget
            ? _value.overBudget
            : overBudget // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateFinancialLogDtoImpl implements _CreateFinancialLogDto {
  const _$CreateFinancialLogDtoImpl({
    @JsonKey(name: 'transaction_type') required this.transactionType,
    required this.amount,
    required this.category,
    required this.description,
    @JsonKey(name: 'necessity_score') this.necessityScore,
    @JsonKey(name: 'associated_mood') this.associatedMood,
    this.location,
    @JsonKey(name: 'payment_method') this.paymentMethod,
    @JsonKey(name: 'planned_purchase') this.plannedPurchase,
    @JsonKey(name: 'savings_allocation') this.savingsAllocation,
    @JsonKey(name: 'budget_category') this.budgetCategory,
    @JsonKey(name: 'over_budget') this.overBudget,
  });

  factory _$CreateFinancialLogDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateFinancialLogDtoImplFromJson(json);

  @override
  @JsonKey(name: 'transaction_type')
  final String transactionType;
  @override
  final double amount;
  @override
  final String category;
  @override
  final String description;
  @override
  @JsonKey(name: 'necessity_score')
  final int? necessityScore;
  @override
  @JsonKey(name: 'associated_mood')
  final String? associatedMood;
  @override
  final String? location;
  @override
  @JsonKey(name: 'payment_method')
  final String? paymentMethod;
  @override
  @JsonKey(name: 'planned_purchase')
  final bool? plannedPurchase;
  @override
  @JsonKey(name: 'savings_allocation')
  final double? savingsAllocation;
  @override
  @JsonKey(name: 'budget_category')
  final String? budgetCategory;
  @override
  @JsonKey(name: 'over_budget')
  final bool? overBudget;

  @override
  String toString() {
    return 'CreateFinancialLogDto(transactionType: $transactionType, amount: $amount, category: $category, description: $description, necessityScore: $necessityScore, associatedMood: $associatedMood, location: $location, paymentMethod: $paymentMethod, plannedPurchase: $plannedPurchase, savingsAllocation: $savingsAllocation, budgetCategory: $budgetCategory, overBudget: $overBudget)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateFinancialLogDtoImpl &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.necessityScore, necessityScore) ||
                other.necessityScore == necessityScore) &&
            (identical(other.associatedMood, associatedMood) ||
                other.associatedMood == associatedMood) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.plannedPurchase, plannedPurchase) ||
                other.plannedPurchase == plannedPurchase) &&
            (identical(other.savingsAllocation, savingsAllocation) ||
                other.savingsAllocation == savingsAllocation) &&
            (identical(other.budgetCategory, budgetCategory) ||
                other.budgetCategory == budgetCategory) &&
            (identical(other.overBudget, overBudget) ||
                other.overBudget == overBudget));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    transactionType,
    amount,
    category,
    description,
    necessityScore,
    associatedMood,
    location,
    paymentMethod,
    plannedPurchase,
    savingsAllocation,
    budgetCategory,
    overBudget,
  );

  /// Create a copy of CreateFinancialLogDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateFinancialLogDtoImplCopyWith<_$CreateFinancialLogDtoImpl>
  get copyWith =>
      __$$CreateFinancialLogDtoImplCopyWithImpl<_$CreateFinancialLogDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateFinancialLogDtoImplToJson(this);
  }
}

abstract class _CreateFinancialLogDto implements CreateFinancialLogDto {
  const factory _CreateFinancialLogDto({
    @JsonKey(name: 'transaction_type') required final String transactionType,
    required final double amount,
    required final String category,
    required final String description,
    @JsonKey(name: 'necessity_score') final int? necessityScore,
    @JsonKey(name: 'associated_mood') final String? associatedMood,
    final String? location,
    @JsonKey(name: 'payment_method') final String? paymentMethod,
    @JsonKey(name: 'planned_purchase') final bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') final double? savingsAllocation,
    @JsonKey(name: 'budget_category') final String? budgetCategory,
    @JsonKey(name: 'over_budget') final bool? overBudget,
  }) = _$CreateFinancialLogDtoImpl;

  factory _CreateFinancialLogDto.fromJson(Map<String, dynamic> json) =
      _$CreateFinancialLogDtoImpl.fromJson;

  @override
  @JsonKey(name: 'transaction_type')
  String get transactionType;
  @override
  double get amount;
  @override
  String get category;
  @override
  String get description;
  @override
  @JsonKey(name: 'necessity_score')
  int? get necessityScore;
  @override
  @JsonKey(name: 'associated_mood')
  String? get associatedMood;
  @override
  String? get location;
  @override
  @JsonKey(name: 'payment_method')
  String? get paymentMethod;
  @override
  @JsonKey(name: 'planned_purchase')
  bool? get plannedPurchase;
  @override
  @JsonKey(name: 'savings_allocation')
  double? get savingsAllocation;
  @override
  @JsonKey(name: 'budget_category')
  String? get budgetCategory;
  @override
  @JsonKey(name: 'over_budget')
  bool? get overBudget;

  /// Create a copy of CreateFinancialLogDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateFinancialLogDtoImplCopyWith<_$CreateFinancialLogDtoImpl>
  get copyWith => throw _privateConstructorUsedError;
}
