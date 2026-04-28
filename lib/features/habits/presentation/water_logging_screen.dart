import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/models/water_log_model.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/data/repositories/water_log_repository.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class WaterLoggingScreen extends StatefulWidget {
  final HabitModel habit;

  const WaterLoggingScreen({
    super.key,
    required this.habit,
  });

  @override
  State<WaterLoggingScreen> createState() => _WaterLoggingScreenState();
}

class _WaterLoggingScreenState extends State<WaterLoggingScreen> {
  final _waterLogRepository = getIt<WaterLogRepository>();
  final _formKey = GlobalKey<FormState>();

  int _intakeVolume = 250; // ml
  bool _cognitiveFog = false;
  int? _energyLevel;
  bool _headache = false;

  bool _isLoading = false;

  final _quickIntakeOptions = [250, 500, 750, 1000];

  Future<void> _submitLog() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final dto = CreateWaterLogDto(
        intakeVolume: _intakeVolume,
        cognitiveFog: _cognitiveFog,
        energyLevel: _energyLevel,
        headache: _headache,
      );

      await _waterLogRepository.createWaterLog(widget.habit.id, dto);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Water log saved successfully!'),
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
        title: const Text('Log Water Intake'),
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textWhite,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Quick Intake Buttons
            const Text(
              'Quick Log',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: _quickIntakeOptions.map((volume) {
                final isSelected = _intakeVolume == volume;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () => setState(() => _intakeVolume = volume),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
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
                        child: Column(
                          children: [
                            Text(
                              '💧',
                              style: const TextStyle(fontSize: 24),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${volume}ml',
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textGray,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Custom Amount
            const Text(
              'Custom Amount',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceDark.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primaryPurple.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _intakeVolume.toString(),
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'ml',
                          style: TextStyle(
                            color: AppColors.textGray,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _intakeVolume += 50),
                      icon: const Icon(Icons.add_circle, size: 40),
                      color: AppColors.primaryPurple,
                    ),
                    IconButton(
                      onPressed: () {
                        if (_intakeVolume > 50) {
                          setState(() => _intakeVolume -= 50);
                        }
                      },
                      icon: const Icon(Icons.remove_circle, size: 40),
                      color: AppColors.primaryPurple,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Cognitive Fog - CRITICAL FOR AI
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
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.psychology,
                        color: AppColors.primaryPurple,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'How\'s Your Mental Clarity?',
                          style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  CheckboxListTile(
                    title: const Text(
                      'Cognitive Fog (struggling to focus/find words)',
                      style: TextStyle(color: AppColors.textWhite, fontSize: 14),
                    ),
                    value: _cognitiveFog,
                    onChanged: (value) => setState(() => _cognitiveFog = value ?? false),
                    activeColor: AppColors.primaryPurple,
                    checkColor: Colors.white,
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    title: const Text(
                      'Headache',
                      style: TextStyle(color: AppColors.textWhite, fontSize: 14),
                    ),
                    value: _headache,
                    onChanged: (value) => setState(() => _headache = value ?? false),
                    activeColor: AppColors.primaryPurple,
                    checkColor: Colors.white,
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Energy Level
            const Text(
              'Energy Level',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(10, (index) {
                final level = index + 1;
                final isSelected = _energyLevel == level;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: GestureDetector(
                      onTap: () => setState(() => _energyLevel = level),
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
                  'Low',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
                Text(
                  'High',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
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
                      'Save Water Log',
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
}
