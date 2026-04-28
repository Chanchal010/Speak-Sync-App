import 'package:flutter/material.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/habits/data/models/study_log_model.dart';
import 'package:speak_sync_app/features/habits/data/models/habit_model.dart';
import 'package:speak_sync_app/features/habits/data/repositories/study_log_repository.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class StudyLoggingScreen extends StatefulWidget {
  final HabitModel habit;

  const StudyLoggingScreen({
    super.key,
    required this.habit,
  });

  @override
  State<StudyLoggingScreen> createState() => _StudyLoggingScreenState();
}

class _StudyLoggingScreenState extends State<StudyLoggingScreen> {
  final _studyLogRepository = getIt<StudyLogRepository>();
  final _formKey = GlobalKey<FormState>();

  DateTime? _scheduledStart;
  DateTime? _scheduledEnd;
  DateTime? _actualStart;
  DateTime? _actualEnd;
  int? _flowStateScore;
  int? _productivityRating;
  int? _interruptionCount;
  List<String> _selectedContextTags = [];

  bool _isLoading = false;

  final _contextTags = const [
    'Deep Work', 'Meeting', 'Admin', 'Learning',
    'Coding', 'Writing', 'Reading', 'Research'
  ];

  Future<void> _submitLog() async {
    if (!_formKey.currentState!.validate()) return;

    if (_scheduledStart == null || _scheduledEnd == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select scheduled start and end times'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final dto = CreateStudyLogDto(
        scheduledStart: _scheduledStart!,
        scheduledEnd: _scheduledEnd!,
        actualStart: _actualStart,
        actualEnd: _actualEnd,
        flowStateScore: _flowStateScore,
        productivityRating: _productivityRating,
        interruptionCount: _interruptionCount,
        contextTags: _selectedContextTags.isEmpty ? null : _selectedContextTags,
      );

      await _studyLogRepository.createStudyLog(widget.habit.id, dto);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Study log saved successfully!'),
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

  Future<void> _selectDateTime(BuildContext context, String field) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 7)),
      lastDate: DateTime.now().add(const Duration(days: 7)),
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

    if (pickedDate != null && mounted) {
      final TimeOfDay? pickedTime = await showTimePicker(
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

      if (pickedTime != null) {
        final selectedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        setState(() {
          switch (field) {
            case 'scheduledStart':
              _scheduledStart = selectedDateTime;
              break;
            case 'scheduledEnd':
              _scheduledEnd = selectedDateTime;
              break;
            case 'actualStart':
              _actualStart = selectedDateTime;
              break;
            case 'actualEnd':
              _actualEnd = selectedDateTime;
              break;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Log Study Session'),
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textWhite,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Scheduled Time
            const Text(
              'Scheduled Time',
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
                  child: _buildDateTimeSelector(
                    label: 'Start',
                    dateTime: _scheduledStart,
                    onTap: () => _selectDateTime(context, 'scheduledStart'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDateTimeSelector(
                    label: 'End',
                    dateTime: _scheduledEnd,
                    onTap: () => _selectDateTime(context, 'scheduledEnd'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Actual Time (Optional)
            ExpansionTile(
              title: const Text(
                'Actual Time (Optional)',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
              iconColor: AppColors.textWhite,
              collapsedIconColor: AppColors.textGray,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildDateTimeSelector(
                        label: 'Actual Start',
                        dateTime: _actualStart,
                        onTap: () => _selectDateTime(context, 'actualStart'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDateTimeSelector(
                        label: 'Actual End',
                        dateTime: _actualEnd,
                        onTap: () => _selectDateTime(context, 'actualEnd'),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Flow State Score
            const Text(
              'Were You in the Zone?',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (index) {
                final score = index + 1;
                final isSelected = _flowStateScore == score;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () => setState(() => _flowStateScore = score),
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
                              _getFlowEmoji(score),
                              style: const TextStyle(fontSize: 24),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              score.toString(),
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textGray,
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
                  'Distracted',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
                Text(
                  'Deep Flow',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Productivity Rating
            const Text(
              'Productivity Rating',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(10, (index) {
                final rating = index + 1;
                final isSelected = _productivityRating == rating;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: GestureDetector(
                      onTap: () => setState(() => _productivityRating = rating),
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
                            rating.toString(),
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

            const SizedBox(height: 24),

            // Context Tags
            const Text(
              'What Type of Work?',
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
              children: _contextTags.map((tag) {
                final isSelected = _selectedContextTags.contains(tag);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedContextTags.remove(tag);
                      } else {
                        _selectedContextTags.add(tag);
                      }
                    });
                  },
                  child: Chip(
                    label: Text(tag),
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

            // Interruption Count
            TextFormField(
              style: const TextStyle(color: AppColors.textWhite),
              decoration: InputDecoration(
                labelText: 'Number of Interruptions',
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
                  _interruptionCount = int.tryParse(value);
                }
              },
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
                      'Save Study Log',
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

  Widget _buildDateTimeSelector({
    required String label,
    required DateTime? dateTime,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.textGray.withOpacity(0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textGray,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              dateTime != null
                  ? '${dateTime.day}/${dateTime.month} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}'
                  : 'Select',
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getFlowEmoji(int score) {
    switch (score) {
      case 1: return '😵';
      case 2: return '😕';
      case 3: return '🙂';
      case 4: return '😊';
      case 5: return '🎯';
      default: return '🙂';
    }
  }
}
