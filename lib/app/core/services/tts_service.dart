import 'package:get/get.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsService extends GetxService {
  late FlutterTts _flutterTts;
  RxBool isEnabled = true.obs;

  Future<TtsService> init() async {
    _flutterTts = FlutterTts();
    return this;
  }

  Future speak(String text, {String lang = 'en-US'}) async {
    if (!isEnabled.value) return;
    await _flutterTts.setLanguage(lang);
    await _flutterTts.speak(text);
  }

  Future stop() async {
    await _flutterTts.stop();
  }
}




