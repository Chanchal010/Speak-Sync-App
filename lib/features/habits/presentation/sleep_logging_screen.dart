import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/models/sleep_log_model.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/data/repositories/sleep_log_repository.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class SleepLoggingScreen extends StatefulWidget {
  final HabitModel habit;

  const SleepLoggingScreen({
    super.key,
    required this.habit,
  });

  @override
  State<SleepLoggingScreen> createState() => _SleepLoggingScreenState();
}

class _SleepLoggingScreenState extends State<SleepLoggingScreen> {
  final _sleepLogRepository = getIt<SleepLogRepository>();
  final _formKey = GlobalKey<FormState>();

  // Form fields
  DateTime? _bedtime;
  DateTime? _wakeTime;
  int _sleepQuality = 5;
  int? _grogginessLevel; // CRITICAL for chronotype detection
  int? _sleepLatency;
  int? _interruptions;
  String? _preSleepActivity;
  int? _screenTimeBefore;
  String? _morningMood;

  bool _isLoading = false;

  final _preSleepActivities = const [
    'Reading', 'Phone', 'TV', 'Coding', 'Exercise', 
    'Meditation', 'Work', 'Socializing'
  ];

  final _morningMoods = const [
    'Refreshed', 'Groggy', 'Energized', 'Tired', 'Neutral'
  ];

  Future<void> _submitLog() async {
    if (!_formKey.currentState!.validate()) return;

    if (_bedtime == null || _wakeTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select bedtime and wake time'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final dto = CreateSleepLogDto(
        bedtime: _bedtime!,
        wakeTime: _wakeTime!,
        sleepQuality: _sleepQuality,
        grogginessLevel: _grogginessLevel,
        sleepLatency: _sleepLatency,
        interruptions: _interruptions,
        preSleepActivity: _preSleepActivity,
        screenTimeBefore: _screenTimeBefore,
        morningMood: _morningMood,
      );

      await _sleepLogRepository.createSleepLog(widget.habit.id, dto);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sleep log saved successfully!'),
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

  Future<void> _selectTime(BuildContext context, bool isBedtime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primaryPurple,
              surface: AppColors.surfaceDark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final now = DateTime.now();
      final selectedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );

      setState(() {
        if (isBedtime) {
          _bedtime = selectedDateTime;
        } else {
          _wakeTime = selectedDateTime;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Log Sleep'),
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textWhite,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Bedtime and Wake Time
            Row(
              children: [
                Expanded(
                  child: _buildTimeSelector(
                    label: 'Bedtime',
                    time: _bedtime,
                    icon: Icons.bedtime,
                    onTap: () => _selectTime(context, true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTimeSelector(
                    label: 'Wake Time',
                    time: _wakeTime,
                    icon: Icons.wb_sunny,
                    onTap: () => _selectTime(context, false),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Sleep Quality
            _buildSlider(
              label: 'Sleep Quality',
              value: _sleepQuality,
              min: 1,
              max: 10,
              onChanged: (value) => setState(() => _sleepQuality = value.round()),
              leftLabel: 'Poor',
              rightLabel: 'Excellent',
            ),

            const SizedBox(height: 24),

            // Grogginess Level - CRITICAL FOR CHRONOTYPE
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
                        Icons.alarm,
                        color: AppColors.primaryPurple,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'How Hard Was It to Wake Up?',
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
                    'Grogginess Level (helps determine your chronotype)',
                    style: TextStyle(
                      color: AppColors.textGray,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: List.generate(10, (index) {
                      final level = index + 1;
                      final isSelected = _grogginessLevel == level;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: GestureDetector(
                            onTap: () => setState(() => _grogginessLevel = level),
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryPurple
                                    : AppColors.surfaceDark.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primaryPurple
                                      : AppColors.textGray.withOpacity(0.3),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  level.toString(),
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : AppColors.textGray,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 12,
                                  ),
                                ),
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
                        'Easy',
                        style: TextStyle(color: AppColors.textGray, fontSize: 11),
                      ),
                      Text(
                        'Very Hard',
                        style: TextStyle(color: AppColors.textGray, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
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
                // Sleep Latency
                TextFormField(
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Time to Fall Asleep (minutes)',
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
                      _sleepLatency = int.tryParse(value);
                    }
                  },
                ),

                const SizedBox(height: 16),

                // Interruptions
                TextFormField(
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Number of Wake-ups',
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
                      _interruptions = int.tryParse(value);
                    }
                  },
                ),

                const SizedBox(height: 16),

                // Pre-Sleep Activity
                _buildDropdown(
                  label: 'Pre-Sleep Activity',
                  value: _preSleepActivity,
                  items: _preSleepActivities,
                  onChanged: (value) => setState(() => _preSleepActivity = value),
                ),

                const SizedBox(height: 16),

                // Screen Time Before Bed
                TextFormField(
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Screen Time Before Bed (minutes)',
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
                      _screenTimeBefore = int.tryParse(value);
                    }
                  },
                ),

                const SizedBox(height: 16),

                // Morning Mood
                _buildDropdown(
                  label: 'Morning Mood',
                  value: _morningMood,
                  items: _morningMoods,
                  onChanged: (value) => setState(() => _morningMood = value),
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
                      'Save Sleep Log',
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

  Widget _buildTimeSelector({
    required String label,
    required DateTime? time,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.textGray.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryPurple, size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textGray,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              time != null
                  ? '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}'
                  : '--:--',
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider({
    required String label,
    required int value,
    required int min,
    required int max,
    required ValueChanged<double> onChanged,
    required String leftLabel,
    required String rightLabel,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                value.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: value.toDouble(),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: max - min,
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

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surfaceDark.withOpacity(0.5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
          dropdownColor: AppColors.surfaceDark,
          style: const TextStyle(color: AppColors.textWhite),
          hint: Text(
            'Select $label',
            style: const TextStyle(color: AppColors.textGray),
          ),
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
