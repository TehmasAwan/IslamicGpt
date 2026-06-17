import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';

class EventModel {
  final String title;
  final String date;
  final String location;
  final String category;
  final LinearGradient gradient;
  final DateTime dateTime;

  EventModel({
    required this.title,
    required this.date,
    required this.location,
    required this.category,
    required this.gradient,
    required this.dateTime,
  });
}

class EventsController extends GetxController {
  final RxList<EventModel> allEvents = <EventModel>[].obs;
  final RxList<EventModel> filteredEvents = <EventModel>[].obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    _initializeEvents();
    filterEvents(DateTime.now());
  }

  void _initializeEvents() {
    allEvents.value = [
      EventModel(
        title: 'Ramadan Iftar Dinner',
        date: 'Mar 15, 2026',
        location: 'Islamic Center Main Hall',
        category: 'Religious',
        gradient: AppColors.purpleGradient,
        dateTime: DateTime(2026, 3, 15),
      ),
      EventModel(
        title: 'Eid-ul-Fitr Preparation',
        date: 'Mar 25, 2026',
        location: 'Community Park',
        category: 'Social',
        gradient: AppColors.goldGradient,
        dateTime: DateTime(2026, 3, 25),
      ),
      EventModel(
        title: 'Quran Recitation Comp.',
        date: 'Apr 10, 2026',
        location: 'Islamic Center',
        category: 'Education',
        gradient: AppColors.tealGradient,
        dateTime: DateTime(2026, 4, 10),
      ),
      EventModel(
        title: 'Youth Seerah Workshop',
        date: 'Apr 15, 2026',
        location: 'Masjid-e-Bilal',
        category: 'Education',
        gradient: AppColors.oceanGradient,
        dateTime: DateTime(2026, 4, 15),
      ),
      EventModel(
        title: 'Community Fundraiser',
        date: 'Mar 5, 2026',
        location: 'Karachi Gymkhana',
        category: 'Charity',
        gradient: AppColors.roseGradient,
        dateTime: DateTime(2026, 3, 5),
      ),
      EventModel(
        title: 'Hajj Seminar 2026',
        date: 'May 5, 2026',
        location: 'Hajj Terminal',
        category: 'Workshop',
        gradient: AppColors.greenGradient,
        dateTime: DateTime(2026, 5, 5),
      ),
      EventModel(
        title: 'Islamic Arts Exhibition',
        date: 'May 12, 2026',
        location: 'Expo Center',
        category: 'Cultural',
        gradient: AppColors.sunsetGradient,
        dateTime: DateTime(2026, 5, 12),
      ),
      EventModel(
        title: 'Zakat Distribution Day',
        date: 'Mar 30, 2026',
        location: 'PECHS Area',
        category: 'Charity',
        gradient: AppColors.darkHeroGradient,
        dateTime: DateTime(2026, 3, 30),
      ),
    ];
  }

  void filterEvents(DateTime date) {
    selectedDate.value = date;
    // For demo, we just show all if no exact match for specific day is found in mock,
    // but in a real app we'd filter by month or proximity.
    // Let's filter by month for "properly like calendar" feel.
    filteredEvents.value = allEvents
        .where((e) => e.dateTime.month == date.month)
        .toList();

    // If empty for this month, show all as fallback
    if (filteredEvents.isEmpty) {
      filteredEvents.value = allEvents;
    }
  }

  void onEventTap(EventModel event) {
    Get.snackbar(
      event.title,
      'Event details coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
