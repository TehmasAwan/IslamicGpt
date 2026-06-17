import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  late GetStorage _storage;

  Future<StorageService> init() async {
    await GetStorage.init();
    _storage = GetStorage();
    return this;
  }

  void saveToken(String token) => _storage.write('token', token);
  String? getToken() => _storage.read('token');
  bool get hasToken => getToken() != null;
  Future<void> clear() => _storage.erase();

  // Generic read/write for preferences
  T? read<T>(String key) => _storage.read<T>(key);
  void write(String key, dynamic value) => _storage.write(key, value);
}
