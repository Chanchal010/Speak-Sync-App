import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/features/sample/presentation/sample_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.textGray),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SampleScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          _buildNotificationItem(
            icon: Icons.task_alt,
            iconColor: AppColors.primaryPurple,
            title: 'Task Completed',
            message: 'You completed "Buy groceries" in Shopping category',
            time: '5 minutes ago',
            isUnread: true,
          ),
          _buildNotificationItem(
            icon: Icons.celebration,
            iconColor: Colors.orange,
            title: '🎉 Streak Milestone!',
            message: 'Congratulations! You\'ve maintained your fitness habit for 7 days straight!',
            time: '2 hours ago',
            isUnread: true,
          ),
          _buildNotificationItem(
            icon: Icons.schedule,
            iconColor: AppColors.accentBlue,
            title: 'Task Reminder',
            message: 'Don\'t forget: "Complete project report" is due tomorrow',
            time: '3 hours ago',
            isUnread: true,
          ),
          _buildNotificationItem(
            icon: Icons.event,
            iconColor: Colors.blue,
            title: 'New Event Added',
            message: 'Team meeting scheduled for tomorrow at 10:00 AM',
            time: '5 hours ago',
            isUnread: false,
          ),
          _buildNotificationItem(
            icon: Icons.star,
            iconColor: Colors.amber,
            title: 'Achievement Unlocked',
            message: 'You\'ve completed 50 tasks this month! Keep up the great work!',
            time: '1 day ago',
            isUnread: false,
          ),
          _buildNotificationItem(
            icon: Icons.update,
            iconColor: AppColors.primaryPurple,
            title: 'Task Updated',
            message: 'Priority changed for "Review code" to Very Important',
            time: '1 day ago',
            isUnread: false,
          ),
          _buildNotificationItem(
            icon: Icons.fitness_center,
            iconColor: Colors.green,
            title: 'Habit Reminder',
            message: 'Time for your daily workout! You\'re doing great!',
            time: '2 days ago',
            isUnread: false,
          ),
          _buildNotificationItem(
            icon: Icons.person_add,
            iconColor: Colors.teal,
            title: 'Welcome to Speak-Sync!',
            message: 'Thanks for joining! Start by creating your first task or habit.',
            time: '3 days ago',
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String message,
    required String time,
    required bool isUnread,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isUnread 
            ? AppColors.surfaceDark.withOpacity(0.8) 
            : AppColors.surfaceDark.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnread 
              ? AppColors.primaryPurple.withOpacity(0.3) 
              : AppColors.textGray.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Handle notification tap
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 16,
                                fontWeight: isUnread ? FontWeight.bold : FontWeight.w500,
                              ),
                            ),
                          ),
                          if (isUnread)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryPurple,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        message,
                        style: TextStyle(
                          color: AppColors.textGray,
                          fontSize: 14,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 12,
                            color: AppColors.textGray.withOpacity(0.6),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            time,
                            style: TextStyle(
                              color: AppColors.textGray.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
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
