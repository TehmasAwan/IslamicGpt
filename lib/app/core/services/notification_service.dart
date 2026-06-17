import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:get/get.dart';

class NotificationService extends GetxService {
  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();

  Future<NotificationService> init() async {
    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const settings = InitializationSettings(android: androidSettings, iOS: iosSettings);

    await _notifications.initialize(settings);

    // Request notification permission on Android 13+
    await _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    return this;
  }

  /// Schedule a prayer reminder notification
  Future<void> schedulePrayerReminder({
    required int id,
    required String prayerName,
    required DateTime scheduledTime,
  }) async {
    // Don't schedule if the time has already passed
    if (scheduledTime.isBefore(DateTime.now())) return;

    final tzSchedule = tz.TZDateTime.from(scheduledTime, tz.local);

    await _notifications.zonedSchedule(
      id,
      '🕌 $prayerName Prayer Time',
      'It\'s time for $prayerName prayer. May Allah accept your prayers.',
      tzSchedule,
      NotificationDetails(
        android: AndroidNotificationDetails(
          'prayer_reminders',
          'Prayer Reminders',
          channelDescription: 'Notifications for Islamic prayer times',
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
          icon: '@mipmap/ic_launcher',
          styleInformation: const BigTextStyleInformation(''),
        ),
        iOS: const DarwinNotificationDetails(presentAlert: true, presentBadge: true, presentSound: true),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  /// Schedule reminders for all 5 prayers
  Future<void> scheduleAllPrayerReminders({required Map<String, DateTime> prayerTimes}) async {
    // Cancel all existing reminders first
    await cancelAllReminders();

    int id = 0;
    for (final entry in prayerTimes.entries) {
      await schedulePrayerReminder(id: id++, prayerName: entry.key, scheduledTime: entry.value);
    }
  }

  /// Cancel all scheduled reminders
  Future<void> cancelAllReminders() async {
    await _notifications.cancelAll();
  }
}
