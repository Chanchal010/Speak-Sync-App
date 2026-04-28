import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/repositories/habit_repository.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';

class AddHabitBottomSheet extends StatefulWidget {
  final VoidCallback onHabitCreated;
  final HabitModel? habitToEdit;

  const AddHabitBottomSheet({
    super.key,
    required this.onHabitCreated,
    this.habitToEdit,
  });

  @override
  State<AddHabitBottomSheet> createState() => _AddHabitBottomSheetState();
}

class _AddHabitBottomSheetState extends State<AddHabitBottomSheet> {
  final _habitRepository = getIt<HabitRepository>();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedHabitType;
  String _selectedColor = '#3B82F6';
  String? _selectedEmoji;
  bool _isLoading = false;

  final _habitTypes = const [
    {'type': 'food', 'label': 'Food', 'emoji': '🍎'},
    {'type': 'exercise', 'label': 'Exercise', 'emoji': '🏋️'},
    {'type': 'financial', 'label': 'Financial', 'emoji': '💰'},
    {'type': 'sleep', 'label': 'Sleep', 'emoji': '😴'},
    {'type': 'study', 'label': 'Study', 'emoji': '📖'},
    {'type': 'water', 'label': 'Water', 'emoji': '💧'},
  ];

  final _colors = const [
    '#3B82F6', // Blue
    '#10B981', // Green
    '#F59E0B', // Amber
    '#EF4444', // Red
    '#8B5CF6', // Purple
    '#EC4899', // Pink
  ];

  @override
  void initState() {
    super.initState();
    if (widget.habitToEdit != null) {
      _nameController.text = widget.habitToEdit!.name;
      _descriptionController.text = widget.habitToEdit!.description ?? '';
      _selectedHabitType = widget.habitToEdit!.habitType;
      _selectedColor = widget.habitToEdit!.color;
      _selectedEmoji = widget.habitToEdit!.icon;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveHabit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedHabitType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a habit type')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      if (widget.habitToEdit == null) {
        // Create new habit
        final dto = CreateHabitDto(
          habitType: _selectedHabitType!,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
          color: _selectedColor,
          icon: _selectedEmoji,
        );

        await _habitRepository.createHabit(dto);
      } else {
        // Update existing habit
        final dto = UpdateHabitDto(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
          color: _selectedColor,
          icon: _selectedEmoji,
        );

        await _habitRepository.updateHabit(widget.habitToEdit!.id, dto);
      }

      if (mounted) {
        Navigator.pop(context);
        widget.onHabitCreated();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.habitToEdit == null
                ? 'Habit created successfully!'
                : 'Habit updated successfully!'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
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
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.habitToEdit == null
                          ? 'Add New Habit'
                          : 'Edit Habit',
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: AppColors.textGray),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Habit Type Selection (only for new habits)
                if (widget.habitToEdit == null) ...[
                  const Text(
                    'Habit Type',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _habitTypes.map((type) {
                      final isSelected =
                          _selectedHabitType == type['type'];
                      return ChoiceChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              type['emoji']!,
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(width: 6),
                            Text(type['label']!),
                          ],
                        ),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedHabitType = type['type'];
                            _selectedEmoji = type['emoji'];
                          });
                        },
                        selectedColor: AppColors.primaryPurple.withOpacity(0.3),
                        backgroundColor: AppColors.surfaceDark.withOpacity(0.5),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.textWhite
                              : AppColors.textGray,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                ],

                // Name Field
                const Text(
                  'Name',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _nameController,
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    hintText: 'e.g., Morning Workout',
                    hintStyle: const TextStyle(color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a habit name';
                    }
                    if (value.length > 100) {
                      return 'Name must be 100 characters or less';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Description Field
                const Text(
                  'Description (Optional)',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionController,
                  style: const TextStyle(color: AppColors.textWhite),
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Add details about your habit...',
                    hintStyle: const TextStyle(color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value != null && value.length > 500) {
                      return 'Description must be 500 characters or less';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Color Selection
                const Text(
                  'Color',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: _colors.map((color) {
                    final isSelected = _selectedColor == color;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedColor = color),
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(int.parse(color.replaceFirst('#', '0xFF'))),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.textWhite
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: isSelected
                            ? const Icon(Icons.check, color: Colors.white, size: 20)
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveHabit,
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
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            widget.habitToEdit == null
                                ? 'Create Habit'
                                : 'Update Habit',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
