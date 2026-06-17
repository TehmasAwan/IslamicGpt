import 'package:get/get.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';
import 'package:islamicgpt/app/data/models/quran_model.dart';

class QuranController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxList<Surah> surahs = <Surah>[].obs;
  final RxList<Ayah> currentAyahs = <Ayah>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSurahs();
  }

  Future<void> fetchSurahs() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _apiService.fetchSurahs();
      surahs.assignAll(data);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAyahs(int surahNumber) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _apiService.fetchAyahs(surahNumber);
      currentAyahs.assignAll(data);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
