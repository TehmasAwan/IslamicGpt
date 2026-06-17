import 'package:get/get.dart';
import 'package:islamicgpt/app/core/services/storage_service.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';
import 'package:islamicgpt/app/data/models/auth_models.dart';

class ProfileController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();
  final ApiService _apiService = ApiService();

  final Rxn<AuthData> userData = Rxn<AuthData>();
  final RxBool isLoading = false.obs;

  final RxInt chatsCount = 0.obs;
  final RxInt savedCount = 0.obs;
  final RxInt streakCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    isLoading.value = true;
    try {
      final data = _storage.read('user');
      if (data != null) {
        final auth = AuthData.fromJson(data);
        userData.value = auth;

        // Fetch real chat counts
        final chats = await _apiService.getChatListings(userId: auth.userId);
        chatsCount.value = chats.length;

        // Mocking saved and streak for now as they are not in backend yet,
        // but showing 0 instead of fake "142" makes it feel more "real" (empty state).
        savedCount.value = 0;
        streakCount.value = 0;
      }
    } catch (e) {
      print('Error loading profile data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  String get fullName => userData.value != null
      ? '${userData.value!.firstName} ${userData.value!.lastName}'
      : 'Muslim User';

  String get email => userData.value?.email ?? 'muslim@example.com';

  void handleItemTap(String label) {
    Get.snackbar(
      label,
      'This feature is coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void updateProfile() {
    handleItemTap('Update Profile');
  }
}
