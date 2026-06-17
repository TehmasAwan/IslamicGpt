import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/app/core/services/theme_service.dart';
import 'package:islamicgpt/app/core/services/storage_service.dart';
import 'package:islamicgpt/app/routes/app_pages.dart';
import 'package:islamicgpt/features/settings/view/settings_view.dart';
import 'package:islamicgpt/features/auth/view/login_view.dart';
import 'package:islamicgpt/features/profile/controller/profile_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverAppBar(
            expandedHeight: 180.h,
            pinned: true,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.sunsetGradient,
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -50,
                      right: -50,
                      child: Container(
                        width: 200.w,
                        height: 200.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.05),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Obx(
                        () => Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.fullName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ).animate().fadeIn().slideY(begin: 0.2),
                            Text(
                              controller.email,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 13.sp,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            // Stats row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _stat(
                                  controller.chatsCount.value.toString(),
                                  'Chats',
                                ),
                                _divider(),
                                _stat(
                                  controller.savedCount.value.toString(),
                                  'Saved',
                                ),
                                _divider(),
                                _stat(
                                  controller.streakCount.value.toString(),
                                  'Streak',
                                ),
                              ],
                            ).animate().fadeIn(delay: 200.ms),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Content
          SliverPadding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 100.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _section('Account', isDark, [
                  _item(
                    Icons.person_outline_rounded,
                    'Personal Info',
                    AppColors.purpleGradient,
                    isDark,
                    onTap: () => controller.handleItemTap('Personal Info'),
                  ),
                  _item(
                    Icons.notifications_none_rounded,
                    'Notifications',
                    AppColors.goldGradient,
                    isDark,
                    onTap: () => controller.handleItemTap('Notifications'),
                  ),
                  _item(
                    Icons.bookmark_outline_rounded,
                    'Saved Content',
                    AppColors.tealGradient,
                    isDark,
                    onTap: () => controller.handleItemTap('Saved Content'),
                  ),
                ]),
                SizedBox(height: 16.h),
                _section('Islamic', isDark, [
                  _item(
                    Icons.favorite_outline_rounded,
                    'My Duas',
                    AppColors.roseGradient,
                    isDark,
                    onTap: () => controller.handleItemTap('My Duas'),
                  ),
                  _item(
                    Icons.menu_book_rounded,
                    'Reading Progress',
                    AppColors.greenGradient,
                    isDark,
                    onTap: () => controller.handleItemTap('Reading Progress'),
                  ),
                ]),
                SizedBox(height: 16.h),
                _section('General', isDark, [
                  _item(
                    Icons.settings_rounded,
                    'Settings',
                    AppColors.purpleGradient,
                    isDark,
                    onTap: () => Get.to(
                      () => const SettingsView(),
                      transition: Transition.rightToLeft,
                    ),
                  ),
                  _darkModeToggle(isDark),
                  _item(
                    Icons.help_outline_rounded,
                    'Help & Support',
                    AppColors.tealGradient,
                    isDark,
                    onTap: () => controller.handleItemTap('Help & Support'),
                  ),
                  if (!isDark) // Extra item only in light mode to test scrolling
                    _item(
                      Icons.info_outline_rounded,
                      'About App',
                      AppColors.oceanGradient,
                      isDark,
                      onTap: () => controller.handleItemTap('About App'),
                    ),
                  _item(
                    Icons.logout_rounded,
                    'Sign Out',
                    AppColors.roseGradient,
                    isDark,
                    isDestructive: true,
                    onTap: () async {
                      try {
                        final storage = Get.find<StorageService>();
                        await storage.clear();
                        Get.offAllNamed(Routes.LOGIN);
                      } catch (e) {
                        Get.offAll(() => const LoginView());
                      }
                    },
                  ),
                ]),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: TextStyle(color: Colors.white70, fontSize: 10.sp),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 28.h,
      color: Colors.white.withOpacity(0.3),
    );
  }

  Widget _section(String title, bool isDark, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textMuted,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : AppColors.purple.withOpacity(0.06),
            ),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _item(
    IconData icon,
    String label,
    LinearGradient gradient,
    bool isDark, {
    bool isDestructive = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: EdgeInsets.all(7.w),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(9.r),
        ),
        child: Icon(icon, color: Colors.white, size: 16.sp),
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: isDestructive
              ? AppColors.error
              : (isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textMuted,
        size: 18.sp,
      ),
    );
  }

  Widget _darkModeToggle(bool isDark) {
    final themeService = Get.find<ThemeService>();
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(7.w),
        decoration: BoxDecoration(
          gradient: AppColors.purpleGradient,
          borderRadius: BorderRadius.circular(9.r),
        ),
        child: Icon(Icons.dark_mode_rounded, color: Colors.white, size: 16.sp),
      ),
      title: Text(
        'Dark Mode',
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
        ),
      ),
      trailing: Switch(
        value: isDark,
        onChanged: (val) => themeService.toggleTheme(),
      ),
    );
  }
}
