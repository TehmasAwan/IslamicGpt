import 'package:get/get_utils/src/get_utils/get_utils.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!GetUtils.isEmail(value)) return 'Invalid email format';
    return null;
  }

  // TODO: Add more validators
}
