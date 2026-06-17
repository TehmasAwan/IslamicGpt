import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/shared/widgets/ayah_card.dart';
import 'package:islamicgpt/shared/widgets/section_header.dart';
import 'package:islamicgpt/features/dashboard/controller/dashboard_controller.dart';
import 'package:islamicgpt/features/chat/view/chat_view.dart';
import 'package:islamicgpt/features/learn/view/learn_view.dart';
import 'package:islamicgpt/features/prayer/view/prayer_view.dart';
import 'package:islamicgpt/features/settings/view/settings_view.dart';
import 'package:islamicgpt/features/events/view/events_view.dart';
import 'package:islamicgpt/features/mosques/view/mosques_view.dart';
import 'package:islamicgpt/features/profile/view/profile_view.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:islamicgpt/app/data/models/hadith_model.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  final _pages = const [
    _HomeTab(),
    ChatView(),
    LearnView(),
    PrayerView(),
    ProfileView(),
  ];

  static const _navItems = [
    _NavData(icon: Icons.home_rounded, label: 'Home'),
    _NavData(icon: Icons.chat_bubble_rounded, label: 'Chat'),
    _NavData(icon: Icons.menu_book_rounded, label: 'Learn'),
    _NavData(icon: Icons.access_time_rounded, label: 'Prayer'),
    _NavData(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(
      () => Scaffold(
        extendBody: true,
        body: _pages[controller.currentIndex],
        bottomNavigationBar: _buildBottomNav(isDark),
      ),
    );
  }

  Widget _buildBottomNav(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.5 : 0.1),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_navItems.length, (index) {
              final item = _navItems[index];
              return Obx(() {
                final isSelected = controller.currentIndex == index;
                return GestureDetector(
                  onTap: () => controller.changeIndex(index),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    padding: EdgeInsets.symmetric(
                      horizontal: isSelected ? 16.w : 12.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.purpleGradient : null,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.icon,
                          size: 20.sp,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textMuted,
                        ),
                        if (isSelected) ...[
                          SizedBox(width: 6.w),
                          Text(
                            item.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              });
            }),
          ),
        ),
      ),
    );
  }
}

class _NavData {
  final IconData icon;
  final String label;
  const _NavData({required this.icon, required this.label});
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  static const _suggestions = [
    'How to perform Tahajjud?',
    'Signs of Day of Judgment',
    'Benefits of Ayatul Kursi',
    'What is Zakat al-Fitr?',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.find<DashboardController>();

    // Dynamic Date Calculation
    final now = DateTime.now();
    final gregorianDate = DateFormat('EEEE, MMM dd').format(now);
    // Mock Hijri (Simplified: using a static offset for demo purposes)
    const hijriYear = 1446;
    const hijriMonth = 'Ramadan';
    final hijriDay = (now.day + 10) % 30 + 1; // Dummy calculation
    final hijriDate = '$hijriDay $hijriMonth $hijriYear AH';

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 140.h,
            pinned: true,
            backgroundColor: Colors.transparent,
            actions: [
              IconButton(
                onPressed: () => controller.fetchDashboardData(),
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                tooltip: 'Refresh',
              ),
              SizedBox(width: 8.w),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: isDark
                      ? AppColors.darkHeroGradient
                      : AppColors.heroGradient,
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 40.h, 20.w, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: AppColors.accent.withOpacity(0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.calendar_month_rounded,
                              size: 10.sp,
                              color: AppColors.accent,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              '$gregorianDate • $hijriDate',
                              style: TextStyle(
                                color: AppColors.accent,
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Assalamu Alaykum 🌙',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ).animate().fadeIn(duration: 600.ms),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 120.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                GestureDetector(
                  onTap: () => controller.changeIndex(1),
                  child: Container(
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : Colors.white,
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.3 : 0.08),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          child: Icon(
                            Icons.search_rounded,
                            color: AppColors.purple,
                            size: 20.sp,
                          ),
                        ),
                        const Expanded(
                          child: Text(
                            'Ask me anything about Islam...',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 6.w),
                          padding: EdgeInsets.all(8.w),
                          decoration: const BoxDecoration(
                            gradient: AppColors.purpleGradient,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: 200.ms),
                SizedBox(height: 16.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _suggestions
                        .map(
                          (s) => Container(
                            margin: EdgeInsets.only(right: 8.w),
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkSurface
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(30.r),
                              border: Border.all(
                                color: isDark
                                    ? Colors.white.withOpacity(0.05)
                                    : AppColors.purple.withOpacity(0.08),
                              ),
                            ),
                            child: Text(
                              s,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ).animate().fadeIn(delay: 300.ms),
                SizedBox(height: 28.h),
                const SectionHeader(title: 'Quick Access'),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    _quickItem(
                      Icons.mosque_rounded,
                      'Mosques',
                      AppColors.greenGradient,
                      isDark,
                      () => _navigateTo(const MosquesView()),
                    ),
                    SizedBox(width: 12.w),
                    _quickItem(
                      Icons.event_rounded,
                      'Events',
                      AppColors.roseGradient,
                      isDark,
                      () => _navigateTo(const EventsView()),
                    ),
                    SizedBox(width: 12.w),
                    _quickItem(
                      Icons.settings_rounded,
                      'Settings',
                      AppColors.oceanGradient,
                      isDark,
                      () => _navigateToSettings(),
                    ),
                    SizedBox(width: 12.w),
                    _quickItem(
                      Icons.dark_mode_rounded,
                      'Theme',
                      AppColors.darkHeroGradient,
                      isDark,
                      () => _navigateToSettings(),
                    ),
                  ],
                ),
                SizedBox(height: 28.h),
                // Verse of the day with Fixed Layout
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(
                      child: SectionHeader(title: 'Verse of the Day'),
                    ),
                    Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkSurface
                            : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Obx(
                        () => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _toggleBtn(
                              'Today',
                              !controller.showYesterday.value,
                              () => controller.toggleYesterdayVerse(false),
                              isDark,
                            ),
                            _toggleBtn(
                              'Yesterday',
                              controller.showYesterday.value,
                              () => controller.toggleYesterdayVerse(true),
                              isDark,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final data = controller.dashboardData.value;
                  if (data == null) {
                    return const Center(child: Text("No data available"));
                  }

                  // Use real data from API
                  return AyahCard(
                    arabicText: data.randomAyah.arabicText,
                    translationText: data.randomAyah.englishTranslation,
                    urduText:
                        data.randomAyah.arabicTafsir ??
                        "", // Using tafsir as fallback for urdu if empty
                    surahInfo:
                        "Surah ${data.randomAyah.surahNumber}:${data.randomAyah.ayahNumber}",
                    onTtsPressed: () => controller.speakVerse(
                      data.randomAyah.englishTranslation,
                    ),
                  ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
                }),
                SizedBox(height: 28.h),
                const SectionHeader(title: 'Today\'s Hadith'),
                SizedBox(height: 16.h),
                Obx(() {
                  if (controller.isLoading.value) {
                    return const SizedBox();
                  }
                  final data = controller.dashboardData.value;
                  if (data == null) return const SizedBox();

                  return _hadithCard(isDark, data.randomHadith);
                }),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _toggleBtn(
    String label,
    bool isSelected,
    VoidCallback onTap,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? AppColors.purple : Colors.white)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: isSelected && !isDark
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? (isDark ? Colors.white : AppColors.purple)
                : AppColors.textMuted,
          ),
        ),
      ),
    );
  }

  static void _navigateTo(Widget page) {
    Get.to(
      () => page,
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 300),
    );
  }

  static void _navigateToSettings() {
    Get.to(
      () => const SettingsView(),
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 300),
    );
  }

  Widget _quickItem(
    IconData icon,
    String label,
    LinearGradient gradient,
    bool isDark,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              height: 50.w,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Center(
                child: Icon(icon, color: Colors.white, size: 22.sp),
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _hadithCard(bool isDark, Hadith hadith) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : AppColors.purple.withOpacity(0.08),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.2)
                : AppColors.purple.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  gradient: AppColors.goldGradient,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.format_quote_rounded,
                  color: Colors.white,
                  size: 16.sp,
                ),
              ),
              SizedBox(width: 12.w),
              if (hadith.narrator != null && hadith.narrator!.isNotEmpty)
                Text(
                  'Narrated by ${hadith.narrator}',
                  style: TextStyle(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            '"${hadith.arabic}\n\n${hadith.english}"',
            style: TextStyle(
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              fontSize: 13.sp,
              height: 1.6,
              fontStyle: FontStyle.italic,
            ),
          ),
          if (hadith.book != null && hadith.book!.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '— ${hadith.book}',
                style: TextStyle(
                  color: AppColors.purple,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
