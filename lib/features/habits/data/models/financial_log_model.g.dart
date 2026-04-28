// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'financial_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinancialLogModelImpl _$$FinancialLogModelImplFromJson(
  Map<String, dynamic> json,
) => _$FinancialLogModelImpl(
  id: json['_id'] as String,
  userId: json['user_id'] as String,
  habitId: json['habit_id'] as String,
  transactionType: json['transaction_type'] as String,
  amount: (json['amount'] as num).toDouble(),
  category: json['category'] as String,
  timeOfPurchase: DateTime.parse(json['time_of_purchase'] as String),
  description: json['description'] as String,
  necessityScore: (json['necessity_score'] as num?)?.toInt(),
  associatedMood: json['associated_mood'] as String?,
  location: json['location'] as String?,
  paymentMethod: json['payment_method'] as String?,
  plannedPurchase: json['planned_purchase'] as bool?,
  savingsAllocation: (json['savings_allocation'] as num?)?.toDouble(),
  budgetCategory: json['budget_category'] as String?,
  overBudget: json['over_budget'] as bool?,
  voiceTranscript: json['voice_transcript'] as String?,
  sentimentScore: (json['sentiment_score'] as num?)?.toDouble(),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$FinancialLogModelImplToJson(
  _$FinancialLogModelImpl instance,
) => <String, dynamic>{
  '_id': instance.id,
  'user_id': instance.userId,
  'habit_id': instance.habitId,
  'transaction_type': instance.transactionType,
  'amount': instance.amount,
  'category': instance.category,
  'time_of_purchase': instance.timeOfPurchase.toIso8601String(),
  'description': instance.description,
  'necessity_score': instance.necessityScore,
  'associated_mood': instance.associatedMood,
  'location': instance.location,
  'payment_method': instance.paymentMethod,
  'planned_purchase': instance.plannedPurchase,
  'savings_allocation': instance.savingsAllocation,
  'budget_category': instance.budgetCategory,
  'over_budget': instance.overBudget,
  'voice_transcript': instance.voiceTranscript,
  'sentiment_score': instance.sentimentScore,
  'created_at': instance.createdAt.toIso8601String(),
};

_$CreateFinancialLogDtoImpl _$$CreateFinancialLogDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateFinancialLogDtoImpl(
  transactionType: json['transaction_type'] as String,
  amount: (json['amount'] as num).toDouble(),
  category: json['category'] as String,
  description: json['description'] as String,
  necessityScore: (json['necessity_score'] as num?)?.toInt(),
  associatedMood: json['associated_mood'] as String?,
  location: json['location'] as String?,
  paymentMethod: json['payment_method'] as String?,
  plannedPurchase: json['planned_purchase'] as bool?,
  savingsAllocation: (json['savings_allocation'] as num?)?.toDouble(),
  budgetCategory: json['budget_category'] as String?,
  overBudget: json['over_budget'] as bool?,
);

Map<String, dynamic> _$$CreateFinancialLogDtoImplToJson(
  _$CreateFinancialLogDtoImpl instance,
) => <String, dynamic>{
  'transaction_type': instance.transactionType,
  'amount': instance.amount,
  'category': instance.category,
  'description': instance.description,
  'necessity_score': instance.necessityScore,
  'associated_mood': instance.associatedMood,
  'location': instance.location,
  'payment_method': instance.paymentMethod,
  'planned_purchase': instance.plannedPurchase,
  'savings_allocation': instance.savingsAllocation,
  'budget_category': instance.budgetCategory,
  'over_budget': instance.overBudget,
};
