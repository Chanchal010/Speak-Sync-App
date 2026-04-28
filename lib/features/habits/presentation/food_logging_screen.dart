import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/models/food_log_model.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/data/repositories/food_log_repository.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class FoodLoggingScreen extends StatefulWidget {
  final HabitModel habit;

  const FoodLoggingScreen({
    super.key,
    required this.habit,
  });

  @override
  State<FoodLoggingScreen> createState() => _FoodLoggingScreenState();
}

class _FoodLoggingScreenState extends State<FoodLoggingScreen> {
  final _foodLogRepository = getIt<FoodLogRepository>();
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String _selectedMealType = 'breakfast';
  String _description = '';
  String _selectedPortion = 'medium';
  int _hungerLevel = 5;
  int _satisfactionLevel = 5;
  String? _selectedEatingSpeed;
  String? _selectedEmotionalState;
  String? _selectedLocation;
  int _distractionLevel = 1;

  bool _isLoading = false;

  final _mealTypes = const [
    {'value': 'breakfast', 'label': 'Breakfast', 'emoji': '🌅'},
    {'value': 'lunch', 'label': 'Lunch', 'emoji': '☀️'},
    {'value': 'dinner', 'label': 'Dinner', 'emoji': '🌙'},
    {'value': 'snack', 'label': 'Snack', 'emoji': '🍿'},
  ];

  final _portions = const ['small', 'medium', 'large'];
  final _eatingSpeeds = const ['slow', 'moderate', 'fast'];
  final _emotionalStates = const ['happy', 'neutral', 'stressed', 'sad'];
  final _locations = const ['home', 'restaurant', 'work', 'car', 'other'];

  Future<void> _submitLog() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final dto = CreateFoodLogDto(
        mealType: _selectedMealType,
        description: _description,
        portion: _selectedPortion,
        hungerLevel: _hungerLevel,
        satisfactionLevel: _satisfactionLevel,
        eatingSpeed: _selectedEatingSpeed,
        emotionalState: _selectedEmotionalState,
        location: _selectedLocation,
        distractionLevel: _distractionLevel,
      );

      await _foodLogRepository.createFoodLog(widget.habit.id, dto);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Food log saved successfully!'),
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
        title: const Text('Log Meal'),
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textWhite,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Meal Type Selection
            const Text(
              'Meal Type',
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
              children: _mealTypes.map((type) {
                final isSelected = _selectedMealType == type['value'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedMealType = type['value'] as String),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
                          type['label'] as String,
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

            // Description
            const Text(
              'What did you eat?',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              style: const TextStyle(color: AppColors.textWhite),
              decoration: InputDecoration(
                hintText: 'e.g., Grilled chicken with vegetables',
                hintStyle: TextStyle(color: AppColors.textGray),
                filled: true,
                fillColor: AppColors.surfaceDark.withOpacity(0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please describe your meal';
                }
                return null;
              },
              onSaved: (value) => _description = value ?? '',
            ),

            const SizedBox(height: 24),

            // Portion Size
            const Text(
              'Portion Size',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: _portions.map((portion) {
                final isSelected = _selectedPortion == portion;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedPortion = portion),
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
                        child: Text(
                          portion.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textGray,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Hunger Level (Before)
            _buildSlider(
              label: 'Hunger Level (Before)',
              value: _hungerLevel,
              min: 1,
              max: 10,
              onChanged: (value) => setState(() => _hungerLevel = value.round()),
              leftLabel: 'Not Hungry',
              rightLabel: 'Very Hungry',
            ),

            const SizedBox(height: 24),

            // Satisfaction Level (After)
            _buildSlider(
              label: 'Satisfaction Level (After)',
              value: _satisfactionLevel,
              min: 1,
              max: 10,
              onChanged: (value) => setState(() => _satisfactionLevel = value.round()),
              leftLabel: 'Not Satisfied',
              rightLabel: 'Very Satisfied',
            ),

            const SizedBox(height: 24),

            // Optional Fields (Collapsible)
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
                // Eating Speed
                _buildDropdown(
                  label: 'Eating Speed',
                  value: _selectedEatingSpeed,
                  items: _eatingSpeeds,
                  onChanged: (value) => setState(() => _selectedEatingSpeed = value),
                ),

                const SizedBox(height: 16),

                // Emotional State
                _buildDropdown(
                  label: 'Emotional State',
                  value: _selectedEmotionalState,
                  items: _emotionalStates,
                  onChanged: (value) => setState(() => _selectedEmotionalState = value),
                ),

                const SizedBox(height: 16),

                // Location
                _buildDropdown(
                  label: 'Location',
                  value: _selectedLocation,
                  items: _locations,
                  onChanged: (value) => setState(() => _selectedLocation = value),
                ),

                const SizedBox(height: 16),

                // Distraction Level
                _buildSlider(
                  label: 'Distraction Level',
                  value: _distractionLevel,
                  min: 1,
                  max: 5,
                  onChanged: (value) => setState(() => _distractionLevel = value.round()),
                  leftLabel: 'Focused',
                  rightLabel: 'Distracted',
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
                      'Save Meal Log',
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
