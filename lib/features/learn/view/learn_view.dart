import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/shared/widgets/section_header.dart';
import 'package:islamicgpt/features/learn/view/quran_view.dart';
import 'package:islamicgpt/features/learn/view/hadith_view.dart';
import 'package:islamicgpt/features/learn/view/duas_view.dart';

class LearnView extends StatelessWidget {
  const LearnView({super.key});

  static final List<Map<String, dynamic>> _categories = [
    {
      'icon': Icons.menu_book_rounded,
      'title': 'Quran',
      'subtitle': '114 Surahs',
      'gradient': AppColors.purpleGradient,
      'pageBuilder': () => const QuranView(),
    },
    {
      'icon': Icons.format_quote_rounded,
      'title': 'Hadith',
      'subtitle': '60k+ narrations',
      'gradient': AppColors.greenGradient,
      'pageBuilder': () => const HadithView(),
    },
    {
      'icon': Icons.favorite_rounded,
      'title': 'Duas',
      'subtitle': 'Daily supplications',
      'gradient': AppColors.sunsetGradient,
      'pageBuilder': () => const DuasView(),
    },
    {
      'icon': Icons.star_rounded,
      'title': 'Aqeedah',
      'subtitle': 'Islamic belief',
      'gradient': AppColors.goldGradient,
      'pageBuilder': null, // Will use generic view
    },
    {
      'icon': Icons.gavel_rounded,
      'title': 'Fiqh',
      'subtitle': 'Islamic law',
      'gradient': AppColors.tealGradient,
      'pageBuilder': null,
    },
    {
      'icon': Icons.history_edu_rounded,
      'title': 'Seerah',
      'subtitle': 'Prophet\'s life',
      'gradient': AppColors.roseGradient,
      'pageBuilder': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 130.h,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.tealGradient,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Learn Islam',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Explore authentic Islamic knowledge',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.all(20.w),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SectionHeader(title: 'Categories'),
                SizedBox(height: 16.h),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.3,
                    crossAxisSpacing: 14.w,
                    mainAxisSpacing: 14.h,
                  ),
                  itemCount: _categories.length,
                  itemBuilder: (context, i) {
                    final cat = _categories[i];
                    final gradient = cat['gradient'] as LinearGradient;
                    return GestureDetector(
                          onTap: () {
                            final builder =
                                cat['pageBuilder'] as Widget Function()?;
                            if (builder != null) {
                              Get.to(
                                builder,
                                transition: Transition.rightToLeft,
                                preventDuplicates: false,
                              );
                            } else {
                              Get.to(
                                () => GenericResourceView(
                                  title: cat['title'] as String,
                                ),
                                transition: Transition.rightToLeft,
                                preventDuplicates: false,
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: gradient,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: gradient.colors.first.withOpacity(
                                    0.35,
                                  ),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            padding: EdgeInsets.all(18.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.w),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Icon(
                                    cat['icon'] as IconData,
                                    color: Colors.white,
                                    size: 22.sp,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  cat['title'] as String,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  cat['subtitle'] as String,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.75),
                                    fontSize: 11.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate(delay: (i * 60).ms)
                        .fadeIn()
                        .scale(begin: const Offset(0.9, 0.9));
                  },
                ),
                SizedBox(height: 100.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class GenericResourceView extends StatelessWidget {
  final String title;
  const GenericResourceView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.purpleGradient),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome_rounded,
              size: 60.sp,
              color: AppColors.purple.withOpacity(0.5),
            ),
            SizedBox(height: 20.h),
            Text(
              'Enchanting Content Incoming',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'We are populating the $title section\nwith authentic sources.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.sp, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
