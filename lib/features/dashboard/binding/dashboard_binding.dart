import 'package:get/get.dart';
import 'package:islamicgpt/features/dashboard/controller/dashboard_controller.dart';
import 'package:islamicgpt/features/learn/controller/quran_controller.dart';
import 'package:islamicgpt/features/learn/controller/hadith_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<QuranController>(() => QuranController());
    Get.lazyPut<HadithController>(() => HadithController());
  }
}
