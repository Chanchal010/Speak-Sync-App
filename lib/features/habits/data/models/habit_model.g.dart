// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HabitConfigModelImpl _$$HabitConfigModelImplFromJson(
  Map<String, dynamic> json,
) => _$HabitConfigModelImpl(
  targetMeals: (json['target_meals'] as num?)?.toInt(),
  trackMacros: json['track_macros'] as bool?,
  targetWorkouts: (json['target_workouts'] as num?)?.toInt(),
  preferredTypes: (json['preferred_types'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  monthlyBudget: (json['monthly_budget'] as num?)?.toDouble(),
  savingsGoal: (json['savings_goal'] as num?)?.toDouble(),
  targetSleepHours: (json['target_sleep_hours'] as num?)?.toDouble(),
  idealBedtime: json['ideal_bedtime'] as String?,
  targetHours: (json['target_hours'] as num?)?.toInt(),
  focusGoal: (json['focus_goal'] as num?)?.toInt(),
  targetIntake: (json['target_intake'] as num?)?.toInt(),
  bodyWeight: (json['body_weight'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$HabitConfigModelImplToJson(
  _$HabitConfigModelImpl instance,
) => <String, dynamic>{
  'target_meals': instance.targetMeals,
  'track_macros': instance.trackMacros,
  'target_workouts': instance.targetWorkouts,
  'preferred_types': instance.preferredTypes,
  'monthly_budget': instance.monthlyBudget,
  'savings_goal': instance.savingsGoal,
  'target_sleep_hours': instance.targetSleepHours,
  'ideal_bedtime': instance.idealBedtime,
  'target_hours': instance.targetHours,
  'focus_goal': instance.focusGoal,
  'target_intake': instance.targetIntake,
  'body_weight': instance.bodyWeight,
};

_$HabitModelImpl _$$HabitModelImplFromJson(Map<String, dynamic> json) =>
    _$HabitModelImpl(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      habitType: json['habit_type'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      color: json['color'] as String,
      icon: json['icon'] as String?,
      isActive: json['is_active'] as bool,
      currentStreak: (json['current_streak'] as num).toInt(),
      longestStreak: (json['longest_streak'] as num).toInt(),
      totalLogs: (json['total_logs'] as num).toInt(),
      config: HabitConfigModel.fromJson(json['config'] as Map<String, dynamic>),
      aiInsights: (json['ai_insights'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      lastAnalyzed: json['last_analyzed'] == null
          ? null
          : DateTime.parse(json['last_analyzed'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$HabitModelImplToJson(_$HabitModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'habit_type': instance.habitType,
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
      'icon': instance.icon,
      'is_active': instance.isActive,
      'current_streak': instance.currentStreak,
      'longest_streak': instance.longestStreak,
      'total_logs': instance.totalLogs,
      'config': instance.config,
      'ai_insights': instance.aiInsights,
      'last_analyzed': instance.lastAnalyzed?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_$CreateHabitDtoImpl _$$CreateHabitDtoImplFromJson(Map<String, dynamic> json) =>
    _$CreateHabitDtoImpl(
      habitType: json['habit_type'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      color: json['color'] as String? ?? '#3B82F6',
      icon: json['icon'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      config: json['config'] == null
          ? const HabitConfigModel()
          : HabitConfigModel.fromJson(json['config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CreateHabitDtoImplToJson(
  _$CreateHabitDtoImpl instance,
) => <String, dynamic>{
  'habit_type': instance.habitType,
  'name': instance.name,
  'description': instance.description,
  'color': instance.color,
  'icon': instance.icon,
  'is_active': instance.isActive,
  'config': instance.config,
};

_$UpdateHabitDtoImpl _$$UpdateHabitDtoImplFromJson(Map<String, dynamic> json) =>
    _$UpdateHabitDtoImpl(
      name: json['name'] as String?,
      description: json['description'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      isActive: json['is_active'] as bool?,
      config: json['config'] == null
          ? null
          : HabitConfigModel.fromJson(json['config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UpdateHabitDtoImplToJson(
  _$UpdateHabitDtoImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'color': instance.color,
  'icon': instance.icon,
  'is_active': instance.isActive,
  'config': instance.config,
};

_$HabitStatsModelImpl _$$HabitStatsModelImplFromJson(
  Map<String, dynamic> json,
) => _$HabitStatsModelImpl(
  totalHabits: (json['total_habits'] as num).toInt(),
  activeHabits: (json['active_habits'] as num).toInt(),
  totalLogs: (json['total_logs'] as num).toInt(),
  longestStreak: (json['longest_streak'] as num).toInt(),
  habitsByType: Map<String, int>.from(json['habits_by_type'] as Map),
);

Map<String, dynamic> _$$HabitStatsModelImplToJson(
  _$HabitStatsModelImpl instance,
) => <String, dynamic>{
  'total_habits': instance.totalHabits,
  'active_habits': instance.activeHabits,
  'total_logs': instance.totalLogs,
  'longest_streak': instance.longestStreak,
  'habits_by_type': instance.habitsByType,
};
