import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/core/services/theme_service.dart';
import 'package:islamicgpt/app/routes/app_pages.dart';
import 'package:islamicgpt/app/theme/app_theme.dart';

class IslamicGptApp extends StatelessWidget {
  const IslamicGptApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = Get.find<ThemeService>();

    return GetMaterialApp(
      title: 'IslamGPT',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeService.theme,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      builder: (context, child) {
        return ScreenUtilInit(
          designSize: const Size(393, 852),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, _) => child!,
        );
      },
    );
  }
}
