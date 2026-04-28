import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_log_model.freezed.dart';
part 'financial_log_model.g.dart';

/// Financial Log Model - Transaction tracking with behavioral analysis
@freezed
class FinancialLogModel with _$FinancialLogModel {
  const factory FinancialLogModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_id') required String habitId,
    
    // Core fields
    @JsonKey(name: 'transaction_type') required String transactionType, // expense, income, savings
    required double amount,
    required String category, // Groceries, Impulse Buy, Fixed Bill, etc
    @JsonKey(name: 'time_of_purchase') required DateTime timeOfPurchase,
    required String description,
    
    // Behavioral analysis (CRUCIAL for AI)
    @JsonKey(name: 'necessity_score') int? necessityScore, // 1-5 (need vs want) - CRUCIAL
    @JsonKey(name: 'associated_mood') String? associatedMood, // Stressed, Happy, Neutral
    
    // Context
    String? location,
    @JsonKey(name: 'payment_method') String? paymentMethod, // card, cash, digital
    @JsonKey(name: 'planned_purchase') bool? plannedPurchase,
    
    // Savings tracking
    @JsonKey(name: 'savings_allocation') double? savingsAllocation, // Percentage of income to savings
    @JsonKey(name: 'budget_category') String? budgetCategory,
    @JsonKey(name: 'over_budget') bool? overBudget,
    
    // Voice & sentiment
    @JsonKey(name: 'voice_transcript') String? voiceTranscript,
    @JsonKey(name: 'sentiment_score') double? sentimentScore,
    
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _FinancialLogModel;

  factory FinancialLogModel.fromJson(Map<String, dynamic> json) =>
      _$FinancialLogModelFromJson(json);
}

/// DTO for creating a financial log
@freezed
class CreateFinancialLogDto with _$CreateFinancialLogDto {
  const factory CreateFinancialLogDto({
    @JsonKey(name: 'transaction_type') required String transactionType,
    required double amount,
    required String category,
    required String description,
    @JsonKey(name: 'necessity_score') int? necessityScore,
    @JsonKey(name: 'associated_mood') String? associatedMood,
    String? location,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'planned_purchase') bool? plannedPurchase,
    @JsonKey(name: 'savings_allocation') double? savingsAllocation,
    @JsonKey(name: 'budget_category') String? budgetCategory,
    @JsonKey(name: 'over_budget') bool? overBudget,
  }) = _CreateFinancialLogDto;

  factory CreateFinancialLogDto.fromJson(Map<String, dynamic> json) =>
      _$CreateFinancialLogDtoFromJson(json);
}
