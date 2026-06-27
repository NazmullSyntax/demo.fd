import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:provider/provider.dart';
import 'package:desh_explorer/providers/auth_provider.dart';
import 'package:desh_explorer/providers/theme_provider.dart';
import 'package:desh_explorer/widgets/profile_header.dart';
import 'package:desh_explorer/widgets/stats_card.dart';
import 'package:desh_explorer/widgets/settings_tile.dart';
import 'package:desh_explorer/widgets/logout_button.dart';
import 'package:desh_explorer/widgets/bottom_navigation.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showLogoutDialog(AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Row(
          children: [
            Icon(
              Icons.logout_rounded,
              color: AppColors.logoutRed,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Text(
              'Log Out',
              style: TextStyles.headline3,
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to log out?',
          style: TextStyles.body1,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyles.title2.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await authProvider.signOut();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.logoutRed,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final user = authProvider.currentUser;

    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.only(bottom: 80.h),
            child: Column(
              children: [
                _buildAppBar(),
                if (user != null) ...[
                  ProfileHeader(
                    user: user,
                    scaleAnimation: _scaleAnimation,
                    onEditProfile: () => _showEditProfileDialog(authProvider),
                  ),
                  SizedBox(height: 24.h),
                  StatsCard(
                    savedTrips: user.savedTrips,
                    favorites: user.favorites,
                    reviews: user.reviews,
                  ),
                  SizedBox(height: 24.h),
                  _buildSettingsSection(themeProvider),
                  SizedBox(height: 16.h),
                  LogoutButton(
                    onPressed: () => _showLogoutDialog(authProvider),
                  ),
                  SizedBox(height: 16.h),
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavigation(selectedIndex: 4),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Profile',
            style: TextStyles.headline2,
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.settings_rounded,
              color: AppColors.textPrimary,
              size: 24.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SettingsTile(
            icon: Icons.notifications_rounded,
            title: 'Notification Preferences',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.dark_mode_rounded,
            title: 'Dark Mode',
            trailing: Switch(
              value: themeProvider.isDarkMode,
              onChanged: (_) => themeProvider.toggleTheme(),
              activeThumbColor: AppColors.primaryBlue,
            ),
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.language_rounded,
            title: 'Language',
            subtitle: 'English',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.lock_rounded,
            title: 'Privacy & Security',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.help_rounded,
            title: 'Help & Support',
            onTap: () {},
          ),
          SettingsTile(
            icon: Icons.info_rounded,
            title: 'About DeshExplorer',
            subtitle: 'Version 1.0.0',
            onTap: () => _showAboutDialog(),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryBlue,
                    AppColors.primaryBlue.withValues(alpha: 0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.explore_rounded,
                color: Colors.white,
                size: 28.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              'DeshExplorer',
              style: TextStyles.headline3.copyWith(
                color: AppColors.primaryBlue,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Version 1.0.0',
              style: TextStyles.subtitle2,
            ),
            SizedBox(height: 8.h),
            Text(
              'Smart Travel Guide & Trip Planner for Bangladesh',
              style: TextStyles.body2,
            ),
            SizedBox(height: 12.h),
            Text(
              '© 2024 DeshExplorer. All rights reserved.',
              style: TextStyles.caption,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyles.title2.copyWith(
                color: AppColors.primaryBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(AuthProvider authProvider) {
    final user = authProvider.currentUser;
    if (user == null) return;

    final nameController = TextEditingController(text: user.name);
    final emailController = TextEditingController(text: user.email);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyles.title2.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final dialogContext = context;
              await authProvider.updateUserProfile(
                name: nameController.text,
                email: emailController.text,
              );
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
              if (!dialogContext.mounted) return;
              ScaffoldMessenger.of(dialogContext).showSnackBar(
                const SnackBar(
                  content: Text('Profile updated successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}