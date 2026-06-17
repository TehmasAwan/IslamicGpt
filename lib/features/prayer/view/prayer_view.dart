import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/features/prayer/controller/prayer_controller.dart';

class PrayerView extends StatelessWidget {
  const PrayerView({super.key});

  static const _prayerIcons = {
    'Fajr': Icons.light_mode_outlined,
    'Dhuhr': Icons.wb_sunny_rounded,
    'Asr': Icons.wb_cloudy_rounded,
    'Maghrib': Icons.nights_stay_rounded,
    'Isha': Icons.dark_mode_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.put(PrayerController());

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return Column(
            children: [
              _buildHeader(isDark, controller),
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Detecting your location...'),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        return Column(
          children: [
            _buildHeader(isDark, controller),
            // Prayer list
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => controller.refreshPrayerTimes(),
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 100.h),
                  itemCount: controller.prayers.length,
                  separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final prayer = controller.prayers[index];
                    final isNext =
                        prayer.name == controller.nextPrayerName.value;

                    return _buildPrayerCard(
                      isDark: isDark,
                      name: prayer.name,
                      time: prayer.time,
                      icon:
                          _prayerIcons[prayer.name] ??
                          Icons.access_time_rounded,
                      isNext: isNext,
                      isPassed: prayer.isPassed,
                      index: index,
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHeader(bool isDark, PrayerController controller) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.oceanGradient),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 30.h),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Prayer Times',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              color: Colors.white70,
                              size: 12.sp,
                            ),
                            SizedBox(width: 4.w),
                            Expanded(
                              child: Obx(
                                () => Text(
                                  controller.locationName.value,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12.sp,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Hijri date badge
                  Obx(
                    () => controller.hijriDate.value.isNotEmpty
                        ? Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Text(
                              controller.hijriDate.value,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ),
                  SizedBox(width: 8.w),
                  // Reminder toggle
                  Obx(
                    () => GestureDetector(
                      onTap: () => controller.toggleReminders(),
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: controller.remindersEnabled.value
                              ? Colors.white.withOpacity(0.25)
                              : Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          controller.remindersEnabled.value
                              ? Icons.notifications_active_rounded
                              : Icons.notifications_off_outlined,
                          color: Colors.white,
                          size: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              // Next prayer card
              Obx(
                () => controller.nextPrayerName.value.isNotEmpty
                    ? Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.access_alarm_rounded,
                                color: Colors.white,
                                size: 22.sp,
                              ),
                            ),
                            SizedBox(width: 14.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Next Prayer',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11.sp,
                                  ),
                                ),
                                Text(
                                  controller.nextPrayerName.value,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  controller.nextPrayerTime.value,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22.sp,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  controller.timeToNext.value,
                                  style: TextStyle(
                                    color: AppColors.accentLight,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn().scale()
                    : const SizedBox(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerCard({
    required bool isDark,
    required String name,
    required String time,
    required IconData icon,
    required bool isNext,
    required bool isPassed,
    required int index,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        gradient: isNext ? AppColors.oceanGradient : null,
        color: isNext ? null : (isDark ? AppColors.darkCard : Colors.white),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isNext
              ? Colors.transparent
              : (isDark
                    ? Colors.white.withOpacity(0.06)
                    : AppColors.purple.withOpacity(0.07)),
        ),
        boxShadow: [
          BoxShadow(
            color: isNext
                ? AppColors.teal.withOpacity(0.3)
                : Colors.black.withOpacity(isDark ? 0.15 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: isNext
                  ? Colors.white.withOpacity(0.2)
                  : AppColors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: isNext
                  ? Colors.white
                  : (isPassed ? AppColors.textMuted : AppColors.teal),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                color: isNext
                    ? Colors.white
                    : (isPassed
                          ? AppColors.textMuted
                          : (isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.textPrimary)),
              ),
            ),
          ),
          if (isPassed && !isNext)
            Container(
              margin: EdgeInsets.only(right: 10.w),
              child: Icon(
                Icons.check_circle_rounded,
                size: 16.sp,
                color: AppColors.success,
              ),
            ),
          if (isNext)
            Container(
              margin: EdgeInsets.only(right: 10.w),
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                'Next',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          Text(
            time,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: isNext
                  ? Colors.white
                  : (isPassed ? AppColors.textMuted : AppColors.teal),
            ),
          ),
        ],
      ),
    ).animate(delay: (index * 70).ms).fadeIn().slideX(begin: 0.1);
  }
}
