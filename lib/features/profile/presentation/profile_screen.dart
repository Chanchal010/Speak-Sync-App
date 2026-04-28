import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/auth/data/repositories/auth_repository.dart';
import 'package:speak_sync_app/core/storage/secure_storage_service.dart';
import 'package:speak_sync_app/features/profile/presentation/edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  String _userName = '';
  String _userEmail = '';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final storage = getIt<SecureStorageService>();
      final name = await storage.getUserName() ?? 'User';
      final email = await storage.getUserEmail() ?? 'user@example.com';

      setState(() {
        _userName = name;
        _userEmail = email;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handleLogout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Logout',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: AppColors.textLight),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textLight),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text(
                'Yes, Logout',
                style: TextStyle(color: AppColors.textWhite),
              ),
            ),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      try {
        final authRepo = getIt<AuthRepository>();
        await authRepo.logout();
        if (mounted) {
          context.go('/login');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Logout failed: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryPurple,
                  ),
                )
              : Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Text(
                            'Profile',
                            style: TextStyle(
                              color: AppColors.textWhite,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.more_horiz, color: AppColors.textGray),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children: [
                          // Profile Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryPurple.withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Avatar
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: AppColors.textWhite,
                                  child: Text(
                                    _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U',
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryPurple,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // User Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _userName,
                                        style: const TextStyle(
                                          color: AppColors.textWhite,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Welcome to Speak-Sync',
                                        style: TextStyle(
                                          color: AppColors.textWhite.withOpacity(0.8),
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Edit Icon
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.textWhite.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.edit_outlined, color: AppColors.textWhite, size: 20),
                                    onPressed: () async {
                                      final result = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const EditProfileScreen(),
                                        ),
                                      );
                                      // Reload user data if profile was updated
                                      if (result == true) {
                                        _loadUserData();
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // First Section
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.surfaceDark,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                _buildMenuItem(
                                  icon: Icons.person_outline,
                                  title: 'Account Details',
                                  subtitle: 'Manage your Account Details',
                                  onTap: () {
                                    // TODO: Navigate to account details
                                  },
                                ),
                                _buildDivider(),
                                _buildMenuItem(
                                  icon: Icons.history,
                                  title: 'Payment History',
                                  subtitle: 'View your past orders',
                                  onTap: () {
                                    // TODO: Navigate to payment history
                                  },
                                ),
                                _buildDivider(),
                                _buildMenuItem(
                                  icon: Icons.notifications_outlined,
                                  title: 'Notification',
                                  subtitle: 'Manage notifications',
                                  onTap: () {
                                    // TODO: Navigate to notifications
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Second Section
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.surfaceDark,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                _buildMenuItem(
                                  icon: Icons.headset_mic_outlined,
                                  title: 'Contact Us',
                                  subtitle: 'Get in touch with support',
                                  onTap: () {
                                    // TODO: Navigate to contact us
                                  },
                                ),
                                _buildDivider(),
                                _buildMenuItem(
                                  icon: Icons.description_outlined,
                                  title: 'Terms & condition',
                                  subtitle: 'Read our terms',
                                  onTap: () {
                                    // TODO: Navigate to terms
                                  },
                                ),
                                _buildDivider(),
                                _buildMenuItem(
                                  icon: Icons.privacy_tip_outlined,
                                  title: 'Privacy Policy',
                                  subtitle: 'Read our privacy policy',
                                  onTap: () {
                                    // TODO: Navigate to privacy policy
                                  },
                                ),
                                _buildDivider(),
                                _buildMenuItem(
                                  icon: Icons.help_outline,
                                  title: 'Get Help',
                                  subtitle: 'FAQ and support',
                                  onTap: () {
                                    // TODO: Navigate to help
                                  },
                                ),
                                _buildDivider(),
                                _buildMenuItem(
                                  icon: Icons.logout,
                                  title: 'Log out',
                                  subtitle: 'Sign out from your account',
                                  titleColor: AppColors.errorRed,
                                  onTap: _handleLogout,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    Color? titleColor,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                icon,
                color: titleColor ?? AppColors.textWhite,
                size: 24,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: titleColor ?? AppColors.textWhite,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textLight.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: AppColors.textLight.withOpacity(0.5),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 56,
      color: AppColors.textGray.withOpacity(0.1),
    );
  }
}
