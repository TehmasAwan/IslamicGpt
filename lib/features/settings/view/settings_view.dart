import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/app/core/services/theme_service.dart';
import 'package:islamicgpt/features/settings/controller/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeService = Get.find<ThemeService>();
    final controller = Get.put(SettingsController());

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: isDark
                ? AppColors.darkHeroGradient
                : AppColors.purpleGradient,
          ),
        ),
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 100.h),
        children: [
          // Appearance
          _sectionLabel('Appearance'),
          _settingsCard(isDark, [
            _toggleTile(
              icon: Icons.dark_mode_rounded,
              gradient: AppColors.purpleGradient,
              label: 'Dark Mode',
              subtitle: isDark ? 'Dark mode is on' : 'Light mode is on',
              value: isDark,
              isDark: isDark,
              onChanged: (val) => themeService.toggleTheme(),
            ),
            _divider(isDark),
            Obx(
              () => _toggleTile(
                icon: Icons.text_fields_rounded,
                gradient: AppColors.tealGradient,
                label: 'Large Text',
                subtitle: 'Increase article font size',
                value: controller.largeTextEnabled.value,
                isDark: isDark,
                onChanged: (val) => controller.toggleLargeText(val),
              ),
            ),
          ]).animate().fadeIn(delay: 100.ms),
          SizedBox(height: 16.h),
          // Notifications
          _sectionLabel('Notifications'),
          _settingsCard(isDark, [
            Obx(
              () => _toggleTile(
                icon: Icons.notifications_rounded,
                gradient: AppColors.goldGradient,
                label: 'Prayer Reminders',
                subtitle: 'Get notified before each prayer',
                value: controller.prayerRemindersEnabled.value,
                isDark: isDark,
                onChanged: (val) => controller.togglePrayerReminders(val),
              ),
            ),
            _divider(isDark),
            Obx(
              () => _toggleTile(
                icon: Icons.campaign_rounded,
                gradient: AppColors.roseGradient,
                label: 'Daily Hadith',
                subtitle: 'Receive a daily hadith notification',
                value: controller.dailyHadithEnabled.value,
                isDark: isDark,
                onChanged: (val) => controller.toggleDailyHadith(val),
              ),
            ),
          ]).animate().fadeIn(delay: 200.ms),
          SizedBox(height: 16.h),
          // Language
          _sectionLabel('Language & Religion'),
          _settingsCard(isDark, [
            Obx(
              () => _navTile(
                icon: Icons.language_rounded,
                gradient: AppColors.greenGradient,
                label: 'App Language',
                value: controller.appLanguage.value,
                isDark: isDark,
                onTap: () => controller.showLanguagePicker(context),
              ),
            ),
            _divider(isDark),
            Obx(
              () => _navTile(
                icon: Icons.calculate_rounded,
                gradient: AppColors.oceanGradient,
                label: 'Calculation Method',
                value: controller.calcMethod.value,
                isDark: isDark,
                onTap: () => controller.showReligionPicker(context),
              ),
            ),
            _divider(isDark),
            Obx(
              () => _navTile(
                icon: Icons.location_on_rounded,
                gradient: AppColors.tealGradient,
                label: 'Location',
                value: controller.locationStr.value,
                isDark: isDark,
                onTap: () {},
              ),
            ),
          ]).animate().fadeIn(delay: 300.ms),
          SizedBox(height: 16.h),
          // App Info
          _sectionLabel('App Info'),
          _settingsCard(isDark, [
            _navTile(
              icon: Icons.info_outline_rounded,
              gradient: AppColors.purpleGradient,
              label: 'Version',
              value: '1.0.0',
              isDark: isDark,
            ),
            _divider(isDark),
            _navTile(
              icon: Icons.star_rounded,
              gradient: AppColors.goldGradient,
              label: 'Rate the App',
              value: '',
              isDark: isDark,
            ),
          ]).animate().fadeIn(delay: 400.ms),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(left: 4.w, bottom: 10.h),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.textMuted,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _settingsCard(bool isDark, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : AppColors.purple.withOpacity(0.06),
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _divider(bool isDark) {
    return Divider(
      height: 0,
      indent: 56.w,
      color: isDark
          ? Colors.white.withOpacity(0.06)
          : Colors.black.withOpacity(0.06),
    );
  }

  Widget _toggleTile({
    required IconData icon,
    required LinearGradient gradient,
    required String label,
    required String subtitle,
    required bool value,
    required bool isDark,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(7.w),
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(9.r),
            ),
            child: Icon(icon, color: Colors.white, size: 16.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _navTile({
    required IconData icon,
    required LinearGradient gradient,
    required String label,
    required String value,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(7.w),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(9.r),
              ),
              child: Icon(icon, color: Colors.white, size: 16.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
            ),
            if (value.isNotEmpty)
              Text(
                value,
                style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
              ),
            SizedBox(width: 4.w),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textMuted,
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }
}
