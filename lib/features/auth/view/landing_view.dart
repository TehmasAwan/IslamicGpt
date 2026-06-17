import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/shared/widgets/custom_button.dart';
import 'package:islamicgpt/app/routes/app_pages.dart';

class LandingView extends StatelessWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient background (top portion)
          Container(
            height: MediaQuery.of(context).size.height * 0.55,
            decoration: const BoxDecoration(gradient: AppColors.heroGradient),
            child: Stack(
              children: [
                Positioned(
                  top: -60,
                  right: -60,
                  child: Container(
                    width: 220.w,
                    height: 220.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.05),
                    ),
                  ),
                ),
                Positioned(
                  top: 80.h,
                  left: -40,
                  child: Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.accent.withOpacity(0.1),
                    ),
                  ),
                ),
                // Mosque icon hero
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 60.h),
                      Container(
                            width: 130.w,
                            height: 130.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.12),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.25),
                                width: 1.5,
                              ),
                            ),
                            child: Icon(
                              Icons.mosque_rounded,
                              size: 65.sp,
                              color: Colors.white,
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 600.ms)
                          .scale(
                            begin: const Offset(0.7, 0.7),
                            curve: Curves.elasticOut,
                          ),
                      SizedBox(height: 20.h),
                      Text(
                        'IslamGPT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28.sp,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ).animate().fadeIn(delay: 300.ms),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bottom card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.52,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBackground : AppColors.background,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(36.r),
                  topRight: Radius.circular(36.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(28.w, 32.h, 28.w, 24.h),
                child: Column(
                  children: [
                    // Drag handle
                    Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : Colors.black12,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                    SizedBox(height: 28.h),
                    Text(
                      'Assalamu Alaykum',
                      style: TextStyle(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
                    SizedBox(height: 10.h),
                    Text(
                      'Explore Islamic knowledge with AI-powered answers from Quran, Hadith & scholarly texts.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: isDark
                            ? AppColors.darkTextMuted
                            : AppColors.textMuted,
                        height: 1.5,
                      ),
                    ).animate().fadeIn(delay: 500.ms),
                    const Spacer(),
                    // Feature pills
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _pill('🤖 AI-Powered', isDark),
                        SizedBox(width: 8.w),
                        _pill('📖 Authentic Sources', isDark),
                        SizedBox(width: 8.w),
                        _pill('🌙 Islamic', isDark),
                      ],
                    ).animate().fadeIn(delay: 600.ms),
                    const Spacer(),
                    CustomButton(
                      text: 'Get Started',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () => Get.toNamed(Routes.REGISTER),
                    ).animate().fadeIn(delay: 700.ms).scale(),
                    SizedBox(height: 12.h),
                    CustomButton(
                      text: 'I already have an account',
                      isOutline: true,
                      onPressed: () => Get.toNamed(Routes.LOGIN),
                    ).animate().fadeIn(delay: 800.ms),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill(String label, bool isDark) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.08)
              : AppColors.purple.withOpacity(0.12),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
      ),
    );
  }
}
