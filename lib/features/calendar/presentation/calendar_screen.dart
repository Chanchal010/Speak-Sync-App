import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/shared/widgets/animated_infinity_icon.dart';
import 'package:speak_sync_app/features/notifications/presentation/notifications_screen.dart';
import 'package:speak_sync_app/features/sample/presentation/sample_screen.dart';
import 'package:speak_sync_app/features/calendar/data/models/event_model.dart';
import 'package:speak_sync_app/features/calendar/data/repositories/event_repository.dart';
import 'package:speak_sync_app/features/calendar/presentation/widgets/add_event_bottom_sheet.dart';
import 'package:speak_sync_app/core/di/injection.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final _eventRepository = getIt<EventRepository>();
  
  Map<DateTime, List<EventModel>> _events = {};
  List<EventModel> _selectedDayEvents = [];
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _loadEventsForMonth();
  }

  Future<void> _loadEventsForMonth() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final events = await _eventRepository.getEventsForMonth(
        _focusedDay.year,
        _focusedDay.month,
      );
      
      if (!mounted) return;
      setState(() {
        _events = events;
        _loadEventsForSelectedDay();
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  void _loadEventsForSelectedDay() {
    if (_selectedDay == null) return;
    
    final selectedDate = DateTime(
      _selectedDay!.year,
      _selectedDay!.month,
      _selectedDay!.day,
    );
    
    if (!mounted) return;
    setState(() {
      _selectedDayEvents = _events[selectedDate] ?? [];
    });
  }

  List<EventModel> _getEventsForDay(DateTime day) {
    final normalizedDay = DateTime(day.year, day.month, day.day);
    return _events[normalizedDay] ?? [];
  }

  Color _getColorForEvent(EventModel event) {
    if (event.colorHex != null) {
      try {
        return Color(int.parse(event.colorHex!.substring(1), radix: 16) + 0xFF000000);
      } catch (e) {
        return AppColors.primaryPurple;
      }
    }
    return AppColors.primaryPurple;
  }

  String _getPriorityLabel(Color color) {
    if (color.value == AppColors.errorRed.value) return 'VI';
    if (color.value == AppColors.warningYellow.value) return 'MI';
    if (color.value == AppColors.successGreen.value) return 'NI';
    return '';
  }

  void _showAddEventSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddEventBottomSheet(
        selectedDate: _selectedDay ?? _focusedDay,
        onEventSaved: () {
          _loadEventsForMonth();
        },
      ),
    );
  }

  void _showEditEventSheet(EventModel event) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddEventBottomSheet(
        selectedDate: event.startTime,
        existingEvent: event,
        onEventSaved: () {
          _loadEventsForMonth();
        },
      ),
    );
  }

  Future<void> _deleteEvent(EventModel event) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        title: const Text(
          'Delete Event',
          style: TextStyle(color: AppColors.textWhite),
        ),
        content: Text(
          'Are you sure you want to delete "${event.title}"?',
          style: const TextStyle(color: AppColors.textGray),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textGray)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: AppColors.errorRed)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await _eventRepository.deleteEvent(event.id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Event deleted successfully'),
              backgroundColor: AppColors.successGreen,
            ),
          );
          _loadEventsForMonth();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error deleting event: $e'),
              backgroundColor: AppColors.errorRed,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const AnimatedInfinityIcon(size: 95),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SampleScreen()),
                        );
                      },
                    ),
                    const Spacer(),
                    const Icon(Icons.graphic_eq, color: AppColors.textGray),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined, color: AppColors.textGray),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const NotificationsScreen()),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.menu, color: AppColors.textGray),
                  ],
                ),
              ),

              // Title with Importance Levels Legend
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    const Text(
                      'calendar',
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'importants levels',
                      style: TextStyle(color: AppColors.textGray, fontSize: 12),
                    ),
                    const SizedBox(width: 8),
                    _buildLevelIndicator(AppColors.errorRed, 'VI'),
                    const SizedBox(width: 6),
                    _buildLevelIndicator(AppColors.warningYellow, 'MI'),
                    const SizedBox(width: 6),
                    _buildLevelIndicator(AppColors.successGreen, 'NI'),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Calendar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TableCalendar<EventModel>(
                  firstDay: DateTime.utc(2024, 1, 1),
                  lastDay: DateTime.utc(2026, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  eventLoader: _getEventsForDay,
                  onDaySelected: (selectedDay, focusedDay) {
                    if (!isSameDay(_selectedDay, selectedDay)) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                        _loadEventsForSelectedDay();
                      });
                    }
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                    _loadEventsForMonth();
                  },
                  calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: AppColors.accentOrange.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: const BoxDecoration(
                      color: AppColors.primaryPurple,
                      shape: BoxShape.circle,
                    ),
                    markersMaxCount: 3,
                    markerDecoration: const BoxDecoration(
                      color: AppColors.primaryPurple,
                      shape: BoxShape.circle,
                    ),
                    defaultTextStyle: const TextStyle(color: AppColors.textWhite),
                    weekendTextStyle: const TextStyle(color: AppColors.textGray),
                    outsideTextStyle: TextStyle(color: AppColors.textGray.withOpacity(0.3)),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(color: AppColors.textWhite, fontSize: 16),
                    leftChevronIcon: Icon(Icons.chevron_left, color: AppColors.textGray),
                    rightChevronIcon: Icon(Icons.chevron_right, color: AppColors.textGray),
                  ),
                  daysOfWeekStyle: const DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: AppColors.textGray, fontSize: 12),
                    weekendStyle: TextStyle(color: AppColors.textGray, fontSize: 12),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Selected Date Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedDay != null
                          ? DateFormat('MMMM dd, yyyy').format(_selectedDay!)
                          : 'Select a date',
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${_selectedDayEvents.length} event${_selectedDayEvents.length != 1 ? 's' : ''}',
                      style: TextStyle(
                        color: AppColors.textGray.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Events List
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryPurple,
                        ),
                      )
                    : _error != null
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: AppColors.errorRed,
                                  size: 48,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Error loading events',
                                  style: TextStyle(
                                    color: AppColors.textGray.withOpacity(0.8),
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextButton(
                                  onPressed: _loadEventsForMonth,
                                  child: const Text(
                                    'Retry',
                                    style: TextStyle(color: AppColors.primaryPurple),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : _selectedDayEvents.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.event_available,
                                      size: 64,
                                      color: AppColors.textGray.withOpacity(0.3),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'No events for this day',
                                      style: TextStyle(
                                        color: AppColors.textGray.withOpacity(0.6),
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Tap + to add an event',
                                      style: TextStyle(
                                        color: AppColors.textGray.withOpacity(0.4),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                itemCount: _selectedDayEvents.length,
                                itemBuilder: (context, index) {
                                  final event = _selectedDayEvents[index];
                                  return _buildEventItem(event);
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddEventSheet,
        backgroundColor: AppColors.primaryPurple,
        child: const Icon(Icons.add, color: AppColors.textWhite),
      ),
    );
  }

  Widget _buildLevelIndicator(Color color, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEventItem(EventModel event) {
    final eventColor = _getColorForEvent(event);
    final priorityLabel = _getPriorityLabel(eventColor);
    
    return Dismissible(
      key: Key(event.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.errorRed,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: AppColors.textWhite),
      ),
      confirmDismiss: (direction) async {
        await _deleteEvent(event);
        return false; // Don't auto-dismiss, we handle it manually
      },
      child: InkWell(
        onTap: () => _showEditEventSheet(event),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surfaceDark.withOpacity(0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: eventColor.withOpacity(0.3), width: 1),
          ),
          child: Row(
            children: [
              // Time
              if (!event.isAllDay)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceDark,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.textGray.withOpacity(0.3)),
                  ),
                  child: Text(
                    DateFormat('HH:mm').format(event.startTime),
                    style: const TextStyle(color: AppColors.textGray, fontSize: 10),
                  ),
                ),
              if (event.isAllDay)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceDark,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.textGray.withOpacity(0.3)),
                  ),
                  child: const Text(
                    'All Day',
                    style: TextStyle(color: AppColors.textGray, fontSize: 10),
                  ),
                ),
              const SizedBox(width: 12),
              
              // Event Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (event.location != null && event.location!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 12,
                            color: AppColors.textGray,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              event.location!,
                              style: TextStyle(
                                color: AppColors.textGray.withOpacity(0.8),
                                fontSize: 12,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (!event.isAllDay) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Until ${DateFormat('HH:mm').format(event.endTime)}',
                        style: TextStyle(
                          color: AppColors.textGray.withOpacity(0.6),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              
              // Priority Indicator
              if (priorityLabel.isNotEmpty)
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: eventColor, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      priorityLabel,
                      style: TextStyle(
                        color: eventColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
