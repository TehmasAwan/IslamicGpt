import 'package:get/get.dart';
import 'package:islamicgpt/app/core/services/storage_service.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final RxBool largeTextEnabled = false.obs;
  final RxBool prayerRemindersEnabled = true.obs;
  final RxBool dailyHadithEnabled = true.obs;

  final RxString appLanguage = 'English'.obs;
  final RxString calcMethod = 'Karachi'.obs;
  final RxString locationStr = 'Karachi'.obs;

  @override
  void onInit() {
    super.onInit();
    largeTextEnabled.value = _storage.read('large_text') ?? false;
    prayerRemindersEnabled.value = _storage.read('prayer_reminders') ?? true;
    dailyHadithEnabled.value = _storage.read('daily_hadith') ?? true;

    appLanguage.value = _storage.read('app_language') ?? 'English';
    calcMethod.value = _storage.read('calc_method') ?? 'Karachi';
    locationStr.value = _storage.read('location_str') ?? 'Karachi';
  }

  void toggleLargeText(bool val) {
    largeTextEnabled.value = val;
    _storage.write('large_text', val);
    // Could eventually trigger a theme/font change
  }

  void togglePrayerReminders(bool val) {
    prayerRemindersEnabled.value = val;
    _storage.write('prayer_reminders', val);
  }

  void toggleDailyHadith(bool val) {
    dailyHadithEnabled.value = val;
    _storage.write('daily_hadith', val);
  }

  void showLanguagePicker(BuildContext context) {
    // Show simple dialog or bottom sheet
    Get.bottomSheet(
      Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Wrap(
          children: [
            ListTile(
              title: const Text('English'),
              onTap: () {
                appLanguage.value = 'English';
                _storage.write('app_language', 'English');
                Get.back();
              },
            ),
            ListTile(
              title: const Text('Urdu'),
              onTap: () {
                appLanguage.value = 'Urdu';
                _storage.write('app_language', 'Urdu');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  void showReligionPicker(BuildContext context) {
    Get.bottomSheet(
      Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Wrap(
          children: [
            ListTile(
              title: const Text('Karachi (ISNA)'),
              onTap: () {
                calcMethod.value = 'Karachi';
                _storage.write('calc_method', 'Karachi');
                Get.back();
              },
            ),
            ListTile(
              title: const Text('Makkah'),
              onTap: () {
                calcMethod.value = 'Makkah';
                _storage.write('calc_method', 'Makkah');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
