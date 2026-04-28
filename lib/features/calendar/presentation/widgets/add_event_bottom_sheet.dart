import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/features/calendar/data/models/event_model.dart';
import 'package:speak_sync_app/features/calendar/data/repositories/event_repository.dart';
import 'package:speak_sync_app/core/di/injection.dart';

class AddEventBottomSheet extends StatefulWidget {
  final DateTime selectedDate;
  final EventModel? existingEvent;
  final VoidCallback onEventSaved;

  const AddEventBottomSheet({
    super.key,
    required this.selectedDate,
    this.existingEvent,
    required this.onEventSaved,
  });

  @override
  State<AddEventBottomSheet> createState() => _AddEventBottomSheetState();
}

class _AddEventBottomSheetState extends State<AddEventBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _eventRepository = getIt<EventRepository>();

  late DateTime _startTime;
  late DateTime _endTime;
  bool _isAllDay = false;
  String? _selectedColor;
  bool _isLoading = false;

  // Priority colors matching task priorities
  final Map<String, String> _colorOptions = {
    '#E94D5C': 'Red',
    '#FFC947': 'Yellow',
    '#4ECDC4': 'Green',
    '#6B46F5': 'Purple',
    '#4D9BF5': 'Blue',
    '#FF8C42': 'Orange',
  };

  @override
  void initState() {
    super.initState();
    if (widget.existingEvent != null) {
      _titleController.text = widget.existingEvent!.title;
      _descriptionController.text = widget.existingEvent!.description ?? '';
      _locationController.text = widget.existingEvent!.location ?? '';
      _startTime = widget.existingEvent!.startTime;
      _endTime = widget.existingEvent!.endTime;
      _isAllDay = widget.existingEvent!.isAllDay;
      _selectedColor = widget.existingEvent!.colorHex;
    } else {
      _startTime = DateTime(
        widget.selectedDate.year,
        widget.selectedDate.month,
        widget.selectedDate.day,
        9,
        0,
      );
      _endTime = _startTime.add(const Duration(hours: 1));
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _selectStartDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startTime,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 730)),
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

    if (date != null && mounted) {
      if (!_isAllDay) {
        final time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(_startTime),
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

        if (time != null) {
          setState(() {
            _startTime = DateTime(
              date.year,
              date.month,
              date.day,
              time.hour,
              time.minute,
            );
            // Adjust end time if it's before start time
            if (_endTime.isBefore(_startTime)) {
              _endTime = _startTime.add(const Duration(hours: 1));
            }
          });
        }
      } else {
        setState(() {
          _startTime = DateTime(date.year, date.month, date.day, 0, 0);
          _endTime = DateTime(date.year, date.month, date.day, 23, 59);
        });
      }
    }
  }

  Future<void> _selectEndDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _endTime,
      firstDate: _startTime,
      lastDate: DateTime.now().add(const Duration(days: 730)),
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

    if (date != null && mounted) {
      if (!_isAllDay) {
        final time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(_endTime),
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

        if (time != null) {
          setState(() {
            _endTime = DateTime(
              date.year,
              date.month,
              date.day,
              time.hour,
              time.minute,
            );
          });
        }
      } else {
        setState(() {
          _endTime = DateTime(date.year, date.month, date.day, 23, 59);
        });
      }
    }
  }

  Future<void> _saveEvent() async {
    if (!_formKey.currentState!.validate()) return;

    if (_endTime.isBefore(_startTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('End time must be after start time'),
          backgroundColor: AppColors.errorRed,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      if (widget.existingEvent != null) {
        // Update existing event
        await _eventRepository.updateEvent(
          widget.existingEvent!.id,
          UpdateEventDto(
            title: _titleController.text,
            description: _descriptionController.text.isEmpty
                ? null
                : _descriptionController.text,
            startTime: _startTime,
            endTime: _endTime,
            location: _locationController.text.isEmpty
                ? null
                : _locationController.text,
            isAllDay: _isAllDay,
            colorHex: _selectedColor,
          ),
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Event updated successfully'),
              backgroundColor: AppColors.successGreen,
            ),
          );
        }
      } else {
        // Create new event
        await _eventRepository.createEvent(
          CreateEventDto(
            title: _titleController.text,
            description: _descriptionController.text.isEmpty
                ? null
                : _descriptionController.text,
            startTime: _startTime,
            endTime: _endTime,
            location: _locationController.text.isEmpty
                ? null
                : _locationController.text,
            isAllDay: _isAllDay,
            colorHex: _selectedColor,
          ),
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Event created successfully'),
              backgroundColor: AppColors.successGreen,
            ),
          );
        }
      }

      widget.onEventSaved();
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.errorRed,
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
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.existingEvent != null ? 'Edit Event' : 'Create Event',
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: AppColors.textGray),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Title
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Title *',
                    labelStyle: const TextStyle(color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Title is required';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Description
                TextFormField(
                  controller: _descriptionController,
                  style: const TextStyle(color: AppColors.textWhite),
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    labelStyle: const TextStyle(color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Location
                TextFormField(
                  controller: _locationController,
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Location',
                    labelStyle: const TextStyle(color: AppColors.textGray),
                    prefixIcon: const Icon(Icons.location_on, color: AppColors.textGray),
                    filled: true,
                    fillColor: AppColors.surfaceDark.withOpacity(0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // All Day Toggle
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceDark.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'All Day',
                        style: TextStyle(color: AppColors.textWhite, fontSize: 16),
                      ),
                      Switch(
                        value: _isAllDay,
                        onChanged: (value) {
                          setState(() {
                            _isAllDay = value;
                            if (value) {
                              _startTime = DateTime(
                                _startTime.year,
                                _startTime.month,
                                _startTime.day,
                                0,
                                0,
                              );
                              _endTime = DateTime(
                                _endTime.year,
                                _endTime.month,
                                _endTime.day,
                                23,
                                59,
                              );
                            }
                          });
                        },
                        activeColor: AppColors.primaryPurple,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Start Time
                InkWell(
                  onTap: _selectStartDateTime,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceDark.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Start Time',
                          style: TextStyle(color: AppColors.textGray),
                        ),
                        Text(
                          _isAllDay
                              ? DateFormat('MMM dd, yyyy').format(_startTime)
                              : DateFormat('MMM dd, yyyy HH:mm').format(_startTime),
                          style: const TextStyle(color: AppColors.textWhite),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // End Time
                InkWell(
                  onTap: _selectEndDateTime,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceDark.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'End Time',
                          style: TextStyle(color: AppColors.textGray),
                        ),
                        Text(
                          _isAllDay
                              ? DateFormat('MMM dd, yyyy').format(_endTime)
                              : DateFormat('MMM dd, yyyy HH:mm').format(_endTime),
                          style: const TextStyle(color: AppColors.textWhite),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Color Selection
                const Text(
                  'Event Color',
                  style: TextStyle(color: AppColors.textGray, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  children: _colorOptions.entries.map((entry) {
                    final isSelected = _selectedColor == entry.key;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedColor = isSelected ? null : entry.key;
                        });
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Color(int.parse(entry.key.substring(1), radix: 16) + 0xFF000000),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? AppColors.textWhite : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: isSelected
                            ? const Icon(Icons.check, color: Colors.white)
                            : null,
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveEvent,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.primaryPurple,
                      disabledBackgroundColor: AppColors.primaryPurple.withOpacity(0.5),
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
                              valueColor: AlwaysStoppedAnimation<Color>(AppColors.textWhite),
                            ),
                          )
                        : Text(
                            widget.existingEvent != null ? 'Update Event' : 'Create Event',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textWhite,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
