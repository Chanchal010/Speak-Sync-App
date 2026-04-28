import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/repositories/habit_repository.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/presentation/widgets/add_habit_bottom_sheet.dart';
import 'package:speak_sync_app/features/habits/presentation/food_logging_screen.dart';
import 'package:speak_sync_app/features/habits/presentation/exercise_logging_screen.dart';
import 'package:speak_sync_app/features/habits/presentation/sleep_logging_screen.dart';
import 'package:speak_sync_app/features/habits/presentation/water_logging_screen.dart';
import 'package:speak_sync_app/features/habits/presentation/financial_logging_screen.dart';
import 'package:speak_sync_app/features/habits/presentation/study_logging_screen.dart';

class HabitDetailScreen extends StatefulWidget {
  final HabitModel habit;
  final VoidCallback onHabitUpdated;
  final VoidCallback onHabitDeleted;

  const HabitDetailScreen({
    super.key,
    required this.habit,
    required this.onHabitUpdated,
    required this.onHabitDeleted,
  });

  @override
  State<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends State<HabitDetailScreen> {
  final _habitRepository = getIt<HabitRepository>();
  late HabitModel _habit;
  bool _isLoading = false;

  final _habitTypes = const {
    'food': {'emoji': '🍎', 'label': 'Food'},
    'exercise': {'emoji': '🏋️', 'label': 'Exercise'},
    'financial': {'emoji': '💰', 'label': 'Financial'},
    'sleep': {'emoji': '😴', 'label': 'Sleep'},
    'study': {'emoji': '📖', 'label': 'Study'},
    'water': {'emoji': '💧', 'label': 'Water'},
  };

  @override
  void initState() {
    super.initState();
    _habit = widget.habit;
  }

  Future<void> _refreshHabit() async {
    try {
      setState(() => _isLoading = true);
      final updatedHabit = await _habitRepository.getHabitById(_habit.id);
      setState(() {
        _habit = updatedHabit;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to refresh: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deleteHabit() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        title: const Text(
          'Delete Habit?',
          style: TextStyle(color: AppColors.textWhite),
        ),
        content: Text(
          'Are you sure you want to delete "${_habit.name}"? This action cannot be undone.',
          style: const TextStyle(color: AppColors.textGray),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.errorRed,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        setState(() => _isLoading = true);
        await _habitRepository.deleteHabit(_habit.id);
        if (mounted) {
          Navigator.pop(context);
          widget.onHabitDeleted();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Habit deleted successfully')),
          );
        }
      } catch (e) {
        setState(() => _isLoading = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _editHabit() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddHabitBottomSheet(
        habitToEdit: _habit,
        onHabitCreated: () {
          widget.onHabitUpdated();
          _refreshHabit();
        },
      ),
    );
  }

  Color _parseColor(String hexColor) {
    try {
      return Color(int.parse(hexColor.replaceFirst('#', '0xFF')));
    } catch (e) {
      return AppColors.primaryPurple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final habitMeta = _habitTypes[_habit.habitType];
    final habitColor = _parseColor(_habit.color);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryPurple,
                  ),
                )
              : CustomScrollView(
                  slivers: [
                    // App Bar
                    SliverAppBar(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: AppColors.textWhite),
                        onPressed: () => Navigator.pop(context),
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.edit,
                              color: AppColors.textWhite),
                          onPressed: _editHabit,
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: AppColors.errorRed),
                          onPressed: _deleteHabit,
                        ),
                      ],
                    ),

                    // Content
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Habit Icon and Name
                            Row(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: habitColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _habit.icon ?? habitMeta?['emoji'] ?? '⭐',
                                      style: const TextStyle(fontSize: 40),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _habit.name,
                                        style: const TextStyle(
                                          color: AppColors.textWhite,
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        habitMeta?['label'] ?? _habit.habitType,
                                        style: const TextStyle(
                                          color: AppColors.textGray,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            if (_habit.description != null &&
                                _habit.description!.isNotEmpty) ...[
                              const SizedBox(height: 16),
                              Text(
                                _habit.description!,
                                style: const TextStyle(
                                  color: AppColors.textGray,
                                  fontSize: 16,
                                ),
                              ),
                            ],

                            const SizedBox(height: 32),

                            // Statistics
                            const Text(
                              'Statistics',
                              style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),

                            Row(
                              children: [
                                Expanded(
                                  child: _buildStatCard(
                                    icon: Icons.local_fire_department,
                                    label: 'Current Streak',
                                    value: '${_habit.currentStreak}',
                                    unit: 'days',
                                    color: Colors.orange,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildStatCard(
                                    icon: Icons.emoji_events,
                                    label: 'Longest Streak',
                                    value: '${_habit.longestStreak}',
                                    unit: 'days',
                                    color: Colors.amber,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildStatCard(
                                    icon: Icons.check_circle,
                                    label: 'Total Logs',
                                    value: '${_habit.totalLogs}',
                                    unit: 'entries',
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildStatCard(
                                    icon: Icons.calendar_today,
                                    label: 'Days Active',
                                    value: _calculateDaysActive(),
                                    unit: 'days',
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),

                            // AI Insights
                            if (_habit.aiInsights.isNotEmpty) ...[
                              const SizedBox(height: 32),
                              const Text(
                                'AI Insights',
                                style: TextStyle(
                                  color: AppColors.textWhite,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              ..._habit.aiInsights.map((insight) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: _buildInsightCard(insight),
                                  )),
                            ],

                            const SizedBox(height: 32),

                            // Metadata
                            _buildMetadataSection(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToLoggingScreen(),
        backgroundColor: AppColors.primaryPurple,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Log Entry',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void _navigateToLoggingScreen() {
    // Navigate to appropriate logging screen based on habit type
    Widget? loggingScreen;

    switch (_habit.habitType) {
      case 'food':
        loggingScreen = FoodLoggingScreen(habit: _habit);
        break;
      case 'exercise':
        loggingScreen = ExerciseLoggingScreen(habit: _habit);
        break;
      case 'sleep':
        loggingScreen = SleepLoggingScreen(habit: _habit);
        break;
      case 'water':
        loggingScreen = WaterLoggingScreen(habit: _habit);
        break;
      case 'financial':
        loggingScreen = FinancialLoggingScreen(habit: _habit);
        break;
      case 'study':
        loggingScreen = StudyLoggingScreen(habit: _habit);
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Logging for ${_habit.habitType} coming soon!'),
            backgroundColor: AppColors.primaryPurple,
          ),
        );
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => loggingScreen!),
    ).then((result) {
      if (result == true) {
        _refreshHabit();
      }
    });
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required String unit,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            unit,
            style: TextStyle(
              color: color.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textGray,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightCard(String insight) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryPurple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryPurple.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline,
            color: AppColors.primaryPurple,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              insight,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.textGray.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMetadataRow('Status', _habit.isActive ? 'Active' : 'Inactive'),
          const SizedBox(height: 8),
          _buildMetadataRow(
            'Created',
            _formatDate(_habit.createdAt),
          ),
          const SizedBox(height: 8),
          _buildMetadataRow(
            'Last Updated',
            _formatDate(_habit.updatedAt),
          ),
          if (_habit.lastAnalyzed != null) ...[
            const SizedBox(height: 8),
            _buildMetadataRow(
              'Last Analyzed',
              _formatDate(_habit.lastAnalyzed!),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetadataRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textGray,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _calculateDaysActive() {
    final now = DateTime.now();
    final created = _habit.createdAt;
    final difference = now.difference(created).inDays;
    return difference.toString();
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
