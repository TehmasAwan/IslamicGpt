import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/app.dart';
import 'package:islamicgpt/app/core/services/storage_service.dart';
import 'package:islamicgpt/app/core/services/theme_service.dart';
import 'package:islamicgpt/app/core/services/tts_service.dart';
import 'package:islamicgpt/app/core/services/notification_service.dart';
import 'package:islamicgpt/features/settings/controller/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  await Get.putAsync(
    () =>
        StorageService()
            .init(),
  );
  Get.put(
    ThemeService()
        .init(),
  );
  Get.put(
    SettingsController(),
  );
  await Get.putAsync(
    () =>
        TtsService()
            .init(),
  );
  await Get.putAsync(
    () =>
        NotificationService()
            .init(),
  );

  runApp(
    const IslamicGptApp(),
  );
}
