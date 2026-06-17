import 'package:get/get.dart';
import 'package:flutter/foundation.dart';
import 'package:islamicgpt/app/core/services/tts_service.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';
import 'package:islamicgpt/app/data/models/dashboard_model.dart';

class DashboardController extends GetxController {
  final ApiService _apiService = ApiService();

  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;

  final showYesterday = false.obs;
  final Rx<DashboardData?> dashboardData = Rx<DashboardData?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardData();
  }

  void changeIndex(int index) {
    _currentIndex.value = index;
  }

  void toggleYesterdayVerse(bool value) {
    showYesterday.value = value;
  }

  Future<void> fetchDashboardData() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      debugPrint('[Dashboard] Fetching dashboard data...');
      final data = await _apiService.fetchDashboardData();
      dashboardData.value = data;
      debugPrint('[Dashboard] Data fetched successfully');
    } catch (e, stackTrace) {
      debugPrint('[Dashboard] Error fetching dashboard data: $e');
      debugPrint('[Dashboard] Stack trace: $stackTrace');
      errorMessage.value = 'Unable to load data. Please ensure the backend server is running.';
    } finally {
      isLoading.value = false;
    }
  }

  void speakVerse(String text, {bool isUrdu = false}) {
    final tts = Get.find<TtsService>();
    tts.speak(text, lang: isUrdu ? 'ur-PK' : 'en-US');
  }
}
