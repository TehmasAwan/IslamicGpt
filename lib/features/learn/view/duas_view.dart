import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/shared/widgets/section_header.dart';
import 'package:islamicgpt/features/learn/view/resource_pdf_view.dart';

class DuasView extends StatelessWidget {
  const DuasView({super.key});

  static final List<Map<String, dynamic>> _duaCategories = [
    {
      'title': 'Morning & Evening',
      'icon': Icons.wb_sunny_rounded,
      'color': AppColors.accent,
    },
    {
      'title': 'Travel',
      'icon': Icons.flight_takeoff_rounded,
      'color': AppColors.teal,
    },
    {
      'title': 'Protection',
      'icon': Icons.shield_rounded,
      'color': AppColors.rose,
    },
    {'title': 'Patience', 'icon': Icons.spa_rounded, 'color': AppColors.purple},
  ];

  static const List<Map<String, String>> _duas = [
    {
      'title': 'Dua for Knowledge',
      'arabic': 'رَّبِّ زِدْنِي عِلْمًا',
      'transliteration': 'Rabbi zidni \'ilma',
      'translation': 'My Lord, increase me in knowledge.',
      'category': 'Daily',
    },
    {
      'title': 'Dua for Parents',
      'arabic': 'رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
      'transliteration': 'Rabbi irhamhuma kama rabbayani sagheera',
      'translation':
          'My Lord, have mercy on them as they brought me up when I was small.',
      'category': 'Family',
    },
    {
      'title': 'Dua for Ease',
      'arabic': 'اللَّهُمَّ لَا سَهْلَ إِلَّا مَا جَعَلْتَهُ سَهْلًا',
      'transliteration': 'Allahumma la sahla illa ma ja\'altahu sahla',
      'translation': 'O Allah, there is no ease except in what You make easy.',
      'category': 'Daily',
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
            expandedHeight: 120.h,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.sunsetGradient,
                ),
                child: Center(
                  child: Text(
                    'Supplications (Duas)',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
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
                // Full PDF Button
                GestureDetector(
                  onTap: () {
                    Get.to(
                      () => const ResourcePdfView(
                        title: 'Comprehensive Dua’s',
                        pdfAssetPath: 'pdfs/Duas.pdf',
                        appBarGradient: AppColors.sunsetGradient,
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      gradient: AppColors.heroGradient,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.purpleDeep.withOpacity(0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Icon(
                            Icons.picture_as_pdf_rounded,
                            color: Colors.white,
                            size: 24.sp,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Comprehensive Dua’s',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'Complete collection of Duas (PDF)',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ).animate().slideY(begin: 0.2, duration: 400.ms).fadeIn(),

                SizedBox(height: 32.h),
                const SectionHeader(title: 'Categories'),
                SizedBox(height: 16.h),
                SizedBox(
                  height: 100.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _duaCategories.length,
                    itemBuilder: (context, i) {
                      final cat = _duaCategories[i];
                      return Container(
                            width: 120.w,
                            margin: EdgeInsets.only(right: 12.w),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkCard : Colors.white,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: (cat['color'] as Color).withOpacity(0.2),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  cat['icon'] as IconData,
                                  color: cat['color'] as Color,
                                  size: 28.sp,
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  cat['title'] as String,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          )
                          .animate(delay: (i * 100).ms)
                          .fadeIn()
                          .slideX(begin: 0.2);
                    },
                  ),
                ),
                SizedBox(height: 32.h),
                const SectionHeader(title: 'Popular Duas'),
                SizedBox(height: 16.h),
                ..._duas.asMap().entries.map((entry) {
                  final d = entry.value;
                  return Container(
                        margin: EdgeInsets.only(bottom: 16.h),
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : Colors.white,
                          borderRadius: BorderRadius.circular(24.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.purple.withOpacity(
                                isDark ? 0.05 : 0.04,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              d['title']!,
                              style: TextStyle(
                                color: AppColors.purple,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              d['arabic']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black87,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              d['transliteration']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 12.sp,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Divider(color: AppColors.purple.withOpacity(0.1)),
                            SizedBox(height: 12.h),
                            Text(
                              d['translation']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white70
                                    : AppColors.textPrimary,
                                fontSize: 13.sp,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      )
                      .animate(delay: (entry.key * 150).ms)
                      .fadeIn()
                      .scale(begin: const Offset(0.95, 0.95));
                }),
                SizedBox(height: 100.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
