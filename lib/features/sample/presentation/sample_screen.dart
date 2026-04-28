import 'package:flutter/material.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';

class SampleScreen extends StatelessWidget {
  const SampleScreen({super.key});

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
          'Sample Feature',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Welcome Card
            _buildSampleCard(
              icon: Icons.waves,
              iconColor: AppColors.primaryPurple,
              title: 'Welcome to Sample Screen',
              description: 'This is a demonstration screen showing various UI components and sample features.',
            ),
            const SizedBox(height: 16),
            
            // Feature 1
            _buildSampleCard(
              icon: Icons.insights,
              iconColor: AppColors.accentBlue,
              title: 'Analytics Dashboard',
              description: 'View your productivity metrics, task completion rates, and habit streaks all in one place.',
              actionLabel: 'View Analytics',
              onActionPressed: () {},
            ),
            const SizedBox(height: 16),
            
            // Feature 2
            _buildSampleCard(
              icon: Icons.psychology,
              iconColor: AppColors.primaryPink,
              title: 'AI Insights',
              description: 'Get personalized recommendations and insights powered by artificial intelligence.',
              actionLabel: 'Explore AI',
              onActionPressed: () {},
            ),
            const SizedBox(height: 16),
            
            // Feature 3
            _buildSampleCard(
              icon: Icons.group,
              iconColor: AppColors.successGreen,
              title: 'Team Collaboration',
              description: 'Share tasks, collaborate on projects, and stay in sync with your team members.',
              actionLabel: 'Invite Team',
              onActionPressed: () {},
            ),
            const SizedBox(height: 16),
            
            // Feature 4
            _buildSampleCard(
              icon: Icons.emoji_events,
              iconColor: AppColors.warningYellow,
              title: 'Achievements',
              description: 'Track your progress and unlock achievements as you complete tasks and build habits.',
              actionLabel: 'View Badges',
              onActionPressed: () {},
            ),
            const SizedBox(height: 16),
            
            // Stats Section
            _buildStatsSection(),
            const SizedBox(height: 16),
            
            // Quick Actions
            _buildQuickActionsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSampleCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.textGray.withOpacity(0.2),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              color: AppColors.textGray.withOpacity(0.8),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          if (actionLabel != null && onActionPressed != null) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onActionPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: iconColor.withOpacity(0.2),
                  foregroundColor: iconColor,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: iconColor.withOpacity(0.3)),
                  ),
                ),
                child: Text(
                  actionLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryPurple.withOpacity(0.3),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Statistics',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  label: 'Tasks',
                  value: '127',
                  icon: Icons.task_alt,
                  color: AppColors.primaryPurple,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Habits',
                  value: '8',
                  icon: Icons.loop,
                  color: AppColors.successGreen,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Streak',
                  value: '15',
                  icon: Icons.local_fire_department,
                  color: AppColors.accentOrange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: AppColors.textGray.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionsSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.textGray.withOpacity(0.2),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildQuickAction(Icons.add_task, 'Add Task', AppColors.primaryPurple),
              _buildQuickAction(Icons.schedule, 'Schedule', AppColors.accentBlue),
              _buildQuickAction(Icons.fitness_center, 'Workout', AppColors.successGreen),
              _buildQuickAction(Icons.restaurant, 'Log Food', AppColors.accentOrange),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: AppColors.textGray.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
