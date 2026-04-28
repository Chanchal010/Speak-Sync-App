import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_model.freezed.dart';
part 'habit_model.g.dart';

/// Configuration for habit type-specific settings
@freezed
class HabitConfigModel with _$HabitConfigModel {
  const factory HabitConfigModel({
    // Food-specific
    @JsonKey(name: 'target_meals') int? targetMeals,
    @JsonKey(name: 'track_macros') bool? trackMacros,
    
    // Exercise-specific
    @JsonKey(name: 'target_workouts') int? targetWorkouts,
    @JsonKey(name: 'preferred_types') List<String>? preferredTypes,
    
    // Financial-specific
    @JsonKey(name: 'monthly_budget') double? monthlyBudget,
    @JsonKey(name: 'savings_goal') double? savingsGoal,
    
    // Sleep-specific
    @JsonKey(name: 'target_sleep_hours') double? targetSleepHours,
    @JsonKey(name: 'ideal_bedtime') String? idealBedtime,
    
    // Study-specific
    @JsonKey(name: 'target_hours') int? targetHours,
    @JsonKey(name: 'focus_goal') int? focusGoal,
    
    // Water-specific
    @JsonKey(name: 'target_intake') int? targetIntake, // ml
    @JsonKey(name: 'body_weight') double? bodyWeight, // kg
  }) = _HabitConfigModel;

  factory HabitConfigModel.fromJson(Map<String, dynamic> json) =>
      _$HabitConfigModelFromJson(json);
}

/// Main habit model
@freezed
class HabitModel with _$HabitModel {
  const factory HabitModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'habit_type') required String habitType,
    required String name,
    String? description,
    required String color,
    String? icon,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'current_streak') required int currentStreak,
    @JsonKey(name: 'longest_streak') required int longestStreak,
    @JsonKey(name: 'total_logs') required int totalLogs,
    required HabitConfigModel config,
    @JsonKey(name: 'ai_insights') required List<String> aiInsights,
    @JsonKey(name: 'last_analyzed') DateTime? lastAnalyzed,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _HabitModel;

  factory HabitModel.fromJson(Map<String, dynamic> json) =>
      _$HabitModelFromJson(json);
}

/// DTO for creating a new habit
@freezed
class CreateHabitDto with _$CreateHabitDto {
  const factory CreateHabitDto({
    @JsonKey(name: 'habit_type') required String habitType,
    required String name,
    String? description,
    @Default('#3B82F6') String color,
    String? icon,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @Default(HabitConfigModel()) HabitConfigModel config,
  }) = _CreateHabitDto;

  factory CreateHabitDto.fromJson(Map<String, dynamic> json) =>
      _$CreateHabitDtoFromJson(json);
}

/// DTO for updating a habit
@freezed
class UpdateHabitDto with _$UpdateHabitDto {
  const factory UpdateHabitDto({
    String? name,
    String? description,
    String? color,
    String? icon,
    @JsonKey(name: 'is_active') bool? isActive,
    HabitConfigModel? config,
  }) = _UpdateHabitDto;

  factory UpdateHabitDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateHabitDtoFromJson(json);
}

/// Stats overview model
@freezed
class HabitStatsModel with _$HabitStatsModel {
  const factory HabitStatsModel({
    @JsonKey(name: 'total_habits') required int totalHabits,
    @JsonKey(name: 'active_habits') required int activeHabits,
    @JsonKey(name: 'total_logs') required int totalLogs,
    @JsonKey(name: 'longest_streak') required int longestStreak,
    @JsonKey(name: 'habits_by_type') required Map<String, int> habitsByType,
  }) = _HabitStatsModel;

  factory HabitStatsModel.fromJson(Map<String, dynamic> json) =>
      _$HabitStatsModelFromJson(json);
}
