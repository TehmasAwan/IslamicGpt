import 'package:get/get.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';
import 'package:islamicgpt/app/data/models/hadith_model.dart';

class HadithController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxList<HadithBook> books = <HadithBook>[].obs;
  final RxList<HadithChapter> chapters = <HadithChapter>[].obs;
  final RxList<Hadith> hadiths = <Hadith>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _apiService.fetchHadithBooks();
      books.assignAll(data);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchChapters(String bookName) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _apiService.fetchHadithChapters(bookName);
      chapters.assignAll(data);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchHadiths(String bookName, {int skip = 0}) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _apiService.fetchHadiths(bookName, skip: skip);
      if (skip == 0) {
        hadiths.assignAll(data);
      } else {
        hadiths.addAll(data);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
