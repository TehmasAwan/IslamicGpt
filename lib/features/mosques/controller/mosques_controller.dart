import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';

class MosquesController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxList<dynamic> mosques = <dynamic>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNearbyMosques();
  }

  Future<void> fetchNearbyMosques() async {
    isLoading.value = true;
    errorMessage.value = '';
    mosques.clear();

    try {
      final position = await _getCurrentLocation();
      final data = await _apiService.fetchNearbyMosques(
        position.latitude,
        position.longitude,
      );

      mosques.assignAll(data);
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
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
        accuracy: LocationAccuracy.medium,
        timeLimit: Duration(seconds: 15),
      ),
    );
  }
}
