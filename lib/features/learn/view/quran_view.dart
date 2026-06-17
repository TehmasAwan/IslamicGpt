import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/features/learn/controller/quran_controller.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuranView extends GetView<QuranController> {
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<QuranController>()) {
      Get.put(QuranController());
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Holy Quran'), centerTitle: true),
      body: Obx(() {
        if (controller.isLoading.value && controller.surahs.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty && controller.surahs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.errorMessage.value),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.fetchSurahs(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.surahs.length,
          itemBuilder: (context, index) {
            final surah = controller.surahs[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.purple.withOpacity(0.1),
                child: Text(
                  surah.number.toString(),
                  style: const TextStyle(color: AppColors.purple),
                ),
              ),
              title: Text(surah.englishName),
              subtitle: Text(surah.englishNameTranslation),
              trailing: Text(
                surah.name,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontFamily: 'Amiri', // Assuming an Arabic font is available
                ),
              ),
              onTap: () => _showSurahAyahs(context, surah),
            );
          },
        );
      }),
    );
  }

  void _showSurahAyahs(BuildContext context, dynamic surah) {
    controller.fetchAyahs(surah.number);
    Get.to(
      () => Scaffold(
        appBar: AppBar(title: Text(surah.englishName)),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            padding: EdgeInsets.all(16.w),
            itemCount: controller.currentAyahs.length,
            itemBuilder: (context, index) {
              final ayah = controller.currentAyahs[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    ayah.arabicText,
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 22.sp, height: 1.5),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    ayah.englishTranslation,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                  const Divider(),
                ],
              );
            },
          );
        }),
      ),
    );
  }
}
