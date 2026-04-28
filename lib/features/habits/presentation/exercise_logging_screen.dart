import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/models/exercise_log_model.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/data/repositories/exercise_log_repository.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class ExerciseLoggingScreen extends StatefulWidget {
  final HabitModel habit;

  const ExerciseLoggingScreen({
    super.key,
    required this.habit,
  });

  @override
  State<ExerciseLoggingScreen> createState() => _ExerciseLoggingScreenState();
}

class _ExerciseLoggingScreenState extends State<ExerciseLoggingScreen> {
  final _exerciseLogRepository = getIt<ExerciseLogRepository>();
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String _selectedActivityType = 'Cardio';
  int _duration = 30;
  int _rpe = 5; // Rate of Perceived Exertion - CRITICAL
  int? _postActivityEnergy;
  List<String> _selectedFocusAreas = [];
  int? _distance;
  int? _caloriesBurned;
  bool _completed = true;

  bool _isLoading = false;

  final _activityTypes = const [
    {'value': 'Cardio', 'emoji': '🏃'},
    {'value': 'Yoga', 'emoji': '🧘'},
    {'value': 'HIIT', 'emoji': '💪'},
    {'value': 'Lifting', 'emoji': '🏋️'},
    {'value': 'Walking', 'emoji': '🚶'},
    {'value': 'Cycling', 'emoji': '🚴'},
    {'value': 'Swimming', 'emoji': '🏊'},
  ];

  final _focusAreaOptions = const [
    'Legs', 'Core', 'Arms', 'Back', 'Chest', 
    'Cardio', 'Flexibility', 'Mobility', 'Mindfulness'
  ];

  Future<void> _submitLog() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final dto = CreateExerciseLogDto(
        activityType: _selectedActivityType,
        duration: _duration,
        rpe: _rpe,
        postActivityEnergy: _postActivityEnergy,
        focusAreas: _selectedFocusAreas.isEmpty ? null : _selectedFocusAreas,
        distance: _distance,
        caloriesBurned: _caloriesBurned,
        completed: _completed,
      );

      await _exerciseLogRepository.createExerciseLog(widget.habit.id, dto);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Exercise log saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Log Exercise'),
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textWhite,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Activity Type Selection
            const Text(
              'Activity Type',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _activityTypes.map((type) {
                final isSelected = _selectedActivityType == type['value'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedActivityType = type['value'] as String),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryPurple
                          : AppColors.surfaceDark.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryPurple
                            : AppColors.textGray.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          type['emoji'] as String,
                          style: const TextStyle(fontSize: 20),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          type['value'] as String,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textGray,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Duration Slider
            _buildSlider(
              label: 'Duration',
              value: _duration,
              min: 5,
              max: 180,
              divisions: 35,
              onChanged: (value) => setState(() => _duration = value.round()),
              leftLabel: '5 min',
              rightLabel: '180 min',
              unit: 'minutes',
            ),

            const SizedBox(height: 24),

            // RPE (Rate of Perceived Exertion) - CRITICAL FOR AI
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primaryPurple.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.favorite,
                        color: AppColors.primaryPurple,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'RPE - How Hard Was It?',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Rate of Perceived Exertion (1-10)',
                    style: TextStyle(
                      color: AppColors.textGray,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSlider(
                    label: '',
                    value: _rpe,
                    min: 1,
                    max: 10,
                    onChanged: (value) => setState(() => _rpe = value.round()),
                    leftLabel: 'Very Easy',
                    rightLabel: 'Maximum Effort',
                    showValue: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Post-Activity Energy
            const Text(
              'How Do You Feel Now?',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (index) {
                final energy = index + 1;
                final isSelected = _postActivityEnergy == energy;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () => setState(() => _postActivityEnergy = energy),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryPurple
                              : AppColors.surfaceDark.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primaryPurple
                                : AppColors.textGray.withOpacity(0.3),
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              _getEnergyEmoji(energy),
                              style: const TextStyle(fontSize: 24),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              energy.toString(),
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textGray,
                                fontSize: 12,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Drained',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
                Text(
                  'Energized',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Focus Areas
            const Text(
              'Focus Areas',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _focusAreaOptions.map((area) {
                final isSelected = _selectedFocusAreas.contains(area);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedFocusAreas.remove(area);
                      } else {
                        _selectedFocusAreas.add(area);
                      }
                    });
                  },
                  child: Chip(
                    label: Text(area),
                    backgroundColor: isSelected
                        ? AppColors.primaryPurple
                        : AppColors.surfaceDark.withOpacity(0.5),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textGray,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primaryPurple
                          : AppColors.textGray.withOpacity(0.3),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Optional Fields
            ExpansionTile(
              title: const Text(
                'Additional Details (Optional)',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
              iconColor: AppColors.textWhite,
              collapsedIconColor: AppColors.textGray,
              children: [
                // Distance
                TextFormField(
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Distance (km)',
                    labelStyle: const TextStyle(color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  onSaved: (value) {
                    if (value != null && value.isNotEmpty) {
                      _distance = int.tryParse(value);
                    }
                  },
                ),

                const SizedBox(height: 16),

                // Calories Burned
                TextFormField(
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Calories Burned',
                    labelStyle: const TextStyle(color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  onSaved: (value) {
                    if (value != null && value.isNotEmpty) {
                      _caloriesBurned = int.tryParse(value);
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Submit Button
            ElevatedButton(
              onPressed: _isLoading ? null : _submitLog,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Save Exercise Log',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String _getEnergyEmoji(int level) {
    switch (level) {
      case 1: return '😫';
      case 2: return '😓';
      case 3: return '😐';
      case 4: return '🙂';
      case 5: return '😄';
      default: return '😐';
    }
  }

  Widget _buildSlider({
    required String label,
    required int value,
    required int min,
    required int max,
    int? divisions,
    required ValueChanged<double> onChanged,
    required String leftLabel,
    required String rightLabel,
    String? unit,
    bool showValue = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  unit != null ? '$value $unit' : value.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        if (showValue) ...[
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryPurple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                value.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Slider(
          value: value.toDouble(),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: divisions ?? (max - min),
          activeColor: AppColors.primaryPurple,
          inactiveColor: AppColors.textGray.withOpacity(0.3),
          onChanged: onChanged,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              leftLabel,
              style: const TextStyle(
                color: AppColors.textGray,
                fontSize: 12,
              ),
            ),
            Text(
              rightLabel,
              style: const TextStyle(
                color: AppColors.textGray,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
