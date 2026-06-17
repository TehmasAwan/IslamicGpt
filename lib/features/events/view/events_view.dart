import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/features/events/controller/events_controller.dart';

class EventsView extends StatelessWidget {
  const EventsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.put(EventsController());

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.roseGradient),
        ),
        title: const Text('Islamic Events'),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Horizontal Calendar Header
          Container(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormat('MMMM yyyy').format(DateTime.now()),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Icon(
                        Icons.calendar_month_rounded,
                        color: AppColors.rose,
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: List.generate(30, (index) {
                      final date = DateTime.now().add(
                        Duration(days: index - 5),
                      );
                      return Obx(() {
                        final isSelected =
                            controller.selectedDate.value.day == date.day &&
                            controller.selectedDate.value.month == date.month;

                        return GestureDetector(
                              onTap: () => controller.filterEvents(date),
                              child: Container(
                                margin: EdgeInsets.only(right: 12.w),
                                width: 45.w,
                                height: 65.h,
                                decoration: BoxDecoration(
                                  gradient: isSelected
                                      ? AppColors.roseGradient
                                      : null,
                                  color: !isSelected
                                      ? (isDark
                                            ? AppColors.darkCard
                                            : Colors.grey.withOpacity(0.1))
                                      : null,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : (isDark
                                              ? Colors.white.withOpacity(0.05)
                                              : Colors.transparent),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      DateFormat(
                                        'E',
                                      ).format(date).toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 8.sp,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? Colors.white
                                            : AppColors.textMuted,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      date.day.toString(),
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w800,
                                        color: isSelected
                                            ? Colors.white
                                            : (isDark
                                                  ? Colors.white70
                                                  : AppColors.textPrimary),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .animate(target: isSelected ? 1 : 0)
                            .scale(
                              begin: const Offset(0.95, 0.95),
                              end: const Offset(1, 1),
                            );
                      });
                    }),
                  ),
                ),
              ],
            ),
          ),

          // Subheader
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Community gatherings',
                  style: TextStyle(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(
                  Icons.filter_list_rounded,
                  color: AppColors.rose,
                  size: 18.sp,
                ),
              ],
            ),
          ),

          // Events list
          Expanded(
            child: Obx(() {
              final events = controller.filteredEvents;

              if (events.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.event_busy_rounded,
                        size: 48.sp,
                        color: AppColors.textMuted,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        'No events found for this month.',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 100.h),
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final event = events[index];
                  final gradient = event.gradient;
                  final category = event.category;

                  return GestureDetector(
                    onTap: () => controller.onEventTap(event),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 16.h),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : Colors.white,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : AppColors.purple.withOpacity(0.07),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(
                              isDark ? 0.2 : 0.05,
                            ),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Gradient left bar
                          Container(
                            width: 6.w,
                            height: 90.h,
                            decoration: BoxDecoration(
                              gradient: gradient,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20.r),
                                bottomLeft: Radius.circular(20.r),
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: gradient.colors.first
                                              .withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(
                                            6.r,
                                          ),
                                        ),
                                        child: Text(
                                          category.toUpperCase(),
                                          style: TextStyle(
                                            fontSize: 8.sp,
                                            fontWeight: FontWeight.w800,
                                            color: gradient.colors.first,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    event.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? AppColors.darkTextPrimary
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today_rounded,
                                        size: 10.sp,
                                        color: AppColors.rose,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        event.date,
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          color: AppColors.textMuted,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Icon(
                                        Icons.location_on_rounded,
                                        size: 10.sp,
                                        color: AppColors.textMuted,
                                      ),
                                      SizedBox(width: 4.w),
                                      Expanded(
                                        child: Text(
                                          event.location,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            color: AppColors.textMuted,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 16.w),
                            padding: EdgeInsets.all(8.w),
                            decoration: BoxDecoration(
                              gradient: gradient,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.white,
                              size: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate(delay: (index * 60).ms).fadeIn().slideX(begin: 0.1);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
