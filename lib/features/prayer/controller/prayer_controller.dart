import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'package:islamicgpt/app/core/services/notification_service.dart';
import 'package:islamicgpt/app/core/services/storage_service.dart';

class PrayerTime {
  final String name;
  final String time;
  final DateTime dateTime;
  final bool isPassed;

  PrayerTime({
    required this.name,
    required this.time,
    required this.dateTime,
    required this.isPassed,
  });
}

class PrayerController extends GetxController {
  final Dio _dio = Dio();

  final RxList<PrayerTime> prayers = <PrayerTime>[].obs;
  final RxString locationName = 'Detecting location...'.obs;
  final RxString nextPrayerName = ''.obs;
  final RxString nextPrayerTime = ''.obs;
  final RxString timeToNext = ''.obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxString hijriDate = ''.obs;
  final RxBool remindersEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Load saved reminder preference
    final storage = Get.find<StorageService>();
    remindersEnabled.value = storage.read('prayer_reminders') ?? false;
    _fetchPrayerTimes();
  }

  Future<void> toggleReminders() async {
    remindersEnabled.value = !remindersEnabled.value;

    // Save preference
    final storage = Get.find<StorageService>();
    storage.write('prayer_reminders', remindersEnabled.value);

    if (remindersEnabled.value) {
      await _scheduleReminders();
    } else {
      await _cancelReminders();
    }
  }

  Future<void> _scheduleReminders() async {
    try {
      final notificationService = Get.find<NotificationService>();
      final Map<String, DateTime> prayerTimesMap = {};

      for (final prayer in prayers) {
        prayerTimesMap[prayer.name] = prayer.dateTime;
      }

      await notificationService.scheduleAllPrayerReminders(
        prayerTimes: prayerTimesMap,
      );
    } catch (e) {
      // Silently handle - notifications are optional
    }
  }

  Future<void> _cancelReminders() async {
    try {
      final notificationService = Get.find<NotificationService>();
      await notificationService.cancelAllReminders();
    } catch (e) {
      // Silently handle
    }
  }

  Future<void> _fetchPrayerTimes() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      // Get device location
      final position = await _getCurrentLocation();

      // Reverse geocode to get city name
      await _getLocationName(position.latitude, position.longitude);

      // Fetch prayer times from Aladhan API
      await _getPrayerTimesFromApi(position.latitude, position.longitude);
    } catch (e) {
      errorMessage.value = e.toString();
      // Fall back to a default location (Karachi)
      try {
        locationName.value = 'Karachi, Pakistan (Default)';
        await _getPrayerTimesFromApi(24.8607, 67.0011);
      } catch (_) {
        errorMessage.value = 'Unable to load prayer times. Please try again.';
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled. Please enable them.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permissions are permanently denied. Please enable them in Settings.',
      );
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 10),
      ),
    );
  }

  Future<void> _getLocationName(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final city = place.locality ?? place.subAdministrativeArea ?? '';
        final country = place.country ?? '';
        locationName.value =
            '$city${city.isNotEmpty && country.isNotEmpty ? ', ' : ''}$country';
      }
    } catch (_) {
      locationName.value =
          'Lat: ${lat.toStringAsFixed(2)}, Lng: ${lng.toStringAsFixed(2)}';
    }
  }

  Future<void> _getPrayerTimesFromApi(double lat, double lng) async {
    final now = DateTime.now();
    final dateStr = DateFormat('dd-MM-yyyy').format(now);

    final response = await _dio.get(
      'https://api.aladhan.com/v1/timings/$dateStr',
      queryParameters: {
        'latitude': lat,
        'longitude': lng,
        'method': 2, // ISNA method
      },
    );

    if (response.statusCode == 200 && response.data['code'] == 200) {
      final timings = response.data['data']['timings'] as Map<String, dynamic>;
      final hijri = response.data['data']['date']['hijri'];

      hijriDate.value =
          '${hijri['day']} ${hijri['month']['en']} ${hijri['year']}';

      final prayerNames = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
      final List<PrayerTime> prayerList = [];
      String? nextName;
      String? nextTime;
      bool foundNext = false;

      for (final name in prayerNames) {
        final rawTime = timings[name] as String;
        // Parse the time (format: "HH:mm (TZ)")
        final timeOnly = rawTime.split(' ').first;
        final parts = timeOnly.split(':');
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);

        // Format to 12-hour
        final prayerDateTime = DateTime(
          now.year,
          now.month,
          now.day,
          hour,
          minute,
        );
        final formattedTime = DateFormat('h:mm a').format(prayerDateTime);
        final isPassed = now.isAfter(prayerDateTime);

        prayerList.add(
          PrayerTime(
            name: name,
            time: formattedTime,
            dateTime: prayerDateTime,
            isPassed: isPassed,
          ),
        );

        if (!isPassed && !foundNext) {
          nextName = name;
          nextTime = formattedTime;
          foundNext = true;

          // Calculate time remaining
          final diff = prayerDateTime.difference(now);
          final hours = diff.inHours;
          final mins = diff.inMinutes % 60;
          if (hours > 0) {
            timeToNext.value = 'in ${hours}h ${mins}m';
          } else {
            timeToNext.value = 'in ${mins}m';
          }
        }
      }

      // If all prayers have passed, next prayer is tomorrow's Fajr
      if (!foundNext && prayerList.isNotEmpty) {
        nextName = 'Fajr';
        nextTime = prayerList.first.time;
        timeToNext.value = 'Tomorrow';
      }

      prayers.value = prayerList;
      nextPrayerName.value = nextName ?? '';
      nextPrayerTime.value = nextTime ?? '';

      // Schedule reminders if enabled
      if (remindersEnabled.value) {
        await _scheduleReminders();
      }
    } else {
      throw Exception('Failed to fetch prayer times from API.');
    }
  }

  Future<void> refreshPrayerTimes() async {
    await _fetchPrayerTimes();
  }
}
