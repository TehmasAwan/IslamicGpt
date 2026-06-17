import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/features/learn/controller/hadith_controller.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/app/data/models/hadith_model.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HadithView extends GetView<HadithController> {
  const HadithView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HadithController>()) {
      Get.put(HadithController());
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        title: const Text('Hadith Collections'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.books.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty && controller.books.isEmpty) {
          return _buildErrorState(() => controller.fetchBooks());
        }

        return ListView.separated(
          padding: EdgeInsets.all(20.w),
          itemCount: controller.books.length,
          separatorBuilder: (context, index) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final book = controller.books[index];
            return _buildBookCard(context, book, isDark);
          },
        );
      }),
    );
  }

  Widget _buildBookCard(BuildContext context, HadithBook book, bool isDark) {
    return Card(
      elevation: 0,
      color: isDark ? AppColors.darkCard : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppColors.purple.withOpacity(0.1)),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        leading: Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.purple.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: const Icon(Icons.menu_book_rounded, color: AppColors.purple),
        ),
        title: Text(
          book.name,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16.sp,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: AppColors.purple,
          size: 24.sp,
        ),
        onTap: () => _navigateToChapters(book.name, isDark),
      ),
    );
  }

  void _navigateToChapters(String bookName, bool isDark) {
    controller.fetchChapters(bookName);
    Get.to(
      () => Scaffold(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.background,
        appBar: AppBar(title: Text(bookName)),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.chapters.isEmpty) {
            // If no chapters, directly show hadiths
            controller.fetchHadiths(bookName);
            return _buildHadithList(bookName, isDark);
          }
          return ListView.builder(
            itemCount: controller.chapters.length,
            itemBuilder: (context, index) {
              final chapter = controller.chapters[index];
              return ListTile(
                title: Text(
                  chapter.chapterEnglish,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                subtitle: Text(
                  chapter.chapterArabic,
                  style: TextStyle(
                    fontFamily: 'Amiri',
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                onTap: () {
                  controller.fetchHadiths(bookName);
                  Get.to(
                    () => _buildHadithList(
                      bookName,
                      isDark,
                      chapter: chapter.chapterEnglish,
                    ),
                  );
                },
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildHadithList(String bookName, bool isDark, {String? chapter}) {
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(title: Text(chapter ?? bookName)),
      body: Obx(() {
        if (controller.isLoading.value && controller.hadiths.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: controller.hadiths.length,
          itemBuilder: (context, index) {
            final hadith = controller.hadiths[index];
            return _buildHadithItem(
              hadith,
              isDark,
            ).animate().fadeIn(delay: (index * 50).ms);
          },
        );
      }),
    );
  }

  Widget _buildHadithItem(Hadith hadith, bool isDark) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (hadith.narrator != null)
            Text(
              'Narrated by ${hadith.narrator}',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
                color: AppColors.purple,
              ),
            ),
          SizedBox(height: 12.h),
          Text(
            hadith.arabic,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 20.sp,
              height: 1.5,
              fontFamily: 'Amiri',
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            hadith.english,
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.5,
              color: isDark ? Colors.white70 : Colors.grey[800],
            ),
          ),
          if (hadith.hadithNumber != null) ...[
            SizedBox(height: 12.h),
            Text(
              'Hadith No: ${hadith.hadithNumber}',
              style: TextStyle(
                fontSize: 11.sp,
                color: isDark ? Colors.white54 : Colors.grey,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildErrorState(VoidCallback onRetry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(controller.errorMessage.value),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
