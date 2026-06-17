import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/shared/widgets/custom_button.dart';
import 'package:islamicgpt/shared/widgets/custom_text_field.dart';
import 'package:islamicgpt/features/auth/controller/auth_controller.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Gradient hero
            Container(
              height: 220.h,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: isDark
                    ? AppColors.darkHeroGradient
                    : AppColors.heroGradient,
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -40,
                    right: -40,
                    child: Container(
                      width: 160.w,
                      height: 160.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.05),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: EdgeInsets.all(24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Container(
                              padding: EdgeInsets.all(8.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Create Account ✨',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Fill in your details to get started',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Form card
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBackground : AppColors.background,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32.r),
                  topRight: Radius.circular(32.r),
                ),
              ),
              transform: Matrix4.translationValues(0, -24, 0),
              padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 24.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: controller.firstNameController,
                          label: 'First Name',
                          hint: 'First name',
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Icon(
                              Icons.person_outline,
                              color: AppColors.purple,
                            ),
                          ),
                        ).animate().fadeIn(delay: 100.ms),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomTextField(
                          controller: controller.lastNameController,
                          label: 'Last Name',
                          hint: 'Last name',
                          prefixIcon: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Icon(
                              Icons.person_outline,
                              color: AppColors.purple,
                            ),
                          ),
                        ).animate().fadeIn(delay: 150.ms),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: controller.emailController,
                    label: 'Email Address',
                    hint: 'Enter your email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(
                        Icons.email_outlined,
                        color: AppColors.purple,
                      ),
                    ),
                  ).animate().fadeIn(delay: 200.ms),
                  SizedBox(height: 16.h),
                  Obx(
                    () => CustomTextField(
                      controller: controller.passwordController,
                      label: 'Password',
                      hint: 'Create a password',
                      isPassword: !controller.isPasswordVisible.value,
                      prefixIcon: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Icon(
                          Icons.lock_outline_rounded,
                          color: AppColors.purple,
                        ),
                      ),
                      suffixIcon: IconButton(
                        onPressed: controller.togglePasswordVisibility,
                        icon: Icon(
                          controller.isPasswordVisible.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 250.ms),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: Obx(
                          () => Checkbox(
                            value: controller.agreeToTerms.value,
                            onChanged: controller.toggleTerms,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            activeColor: AppColors.purple,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          'I agree to the Terms & Conditions and Privacy Policy',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: isDark
                                ? AppColors.darkTextMuted
                                : AppColors.textMuted,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 300.ms),
                  SizedBox(height: 24.h),
                  Obx(
                    () => CustomButton(
                      text: 'Create Account',
                      isLoading: controller.isLoading.value,
                      icon: Icons.check_circle_outline_rounded,
                      onPressed: () => controller.signup(),
                    ),
                  ).animate().fadeIn(delay: 400.ms).scale(),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: isDark
                              ? AppColors.darkTextMuted
                              : AppColors.textMuted,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: ShaderMask(
                          shaderCallback: (b) =>
                              AppColors.purpleGradient.createShader(b),
                          child: Text(
                            'Sign In',
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 500.ms),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
