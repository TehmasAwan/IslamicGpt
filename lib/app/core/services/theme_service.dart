import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService extends GetxService {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  RxBool isDarkMode = false.obs;

  ThemeService init() {
    isDarkMode.value = _loadThemeFromBox();
    return this;
  }

  bool _loadThemeFromBox() => _box.read(_key) ?? false;

  ThemeMode get theme => isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(theme);
    _box.write(_key, isDarkMode.value);
  }
}




