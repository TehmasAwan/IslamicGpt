import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final List<
    Map<
      String,
      dynamic
    >
  >?
  hadithRefs;
  final List<
    Map<
      String,
      dynamic
    >
  >?
  quranRefs;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.hadithRefs,
    this.quranRefs,
  });
}

class ChatController
    extends
        GetxController {
  final ApiService
  _apiService =
      ApiService();

  final RxList<
    ChatMessage
  >
  messages =
      <ChatMessage>[]
          .obs;
  final RxBool
  isLoading =
      false.obs;
  final RxString
  errorMessage =
      ''.obs;

  // Session management
  String
  _sessionId =
      DateTime.now()
          .millisecondsSinceEpoch
          .toString();
  // TODO: Replace with actual user ID from auth
  final String
  _userId = '1';

  @override
  void onInit() {
    super.onInit();
    // Add welcome message
    messages.add(
      ChatMessage(
        text:
            "Assalamu Alykum! Welcome to IslamGPT! 🌙\n\n"
            "How can I help you today regarding Islam from the Quran and Hadith?\n\n"
            "You can ask me about:\n"
            "• Quran verses (with Arabic & translation)\n"
            "• Hadith references (with Arabic & translation)\n"
            "• Prophet Muhammad ﷺ & his family\n"
            "• All Prophets & their stories\n"
            "• Salah, Fasting, Hajj, Zakat\n"
            "• Islamic history & events\n"
            "• Daily duas & supplications\n"
            "• Fiqh & Islamic rulings\n\n"
            "Feel free to ask in your own words!",
        isUser:
            false,
      ),
    );
  }

  Future<void>
  sendMessage(
    String text,
  ) async {
    if (text
        .trim()
        .isEmpty)
      return;

    // Add user message
    messages.add(
      ChatMessage(
        text: text
            .trim(),
        isUser:
            true,
      ),
    );
    isLoading
            .value =
        true;
    errorMessage
            .value =
        '';

    try {
      debugPrint(
        '[Chat] Sending message: ${text.trim()}',
      );
      final response = await _apiService.generateAiResponse(
        query: text
            .trim(),
        userId:
            _userId,
        sessionId:
            _sessionId,
      );

      debugPrint(
        '[Chat] Response received: ${response.keys.toList()}',
      );
      final aiText =
          response['ai_response'] ??
          'No response received.';
      final hadith =
          response['hadith']
              as List<
                dynamic
              >? ??
          [];
      final quran =
          response['quran']
              as List<
                dynamic
              >? ??
          [];

      messages.add(
        ChatMessage(
          text:
              aiText,
          isUser:
              false,
          hadithRefs:
              hadith
                  .isEmpty
              ? []
              : hadith
                    .cast<
                      Map<
                        String,
                        dynamic
                      >
                    >(),
          quranRefs:
              quran
                  .isEmpty
              ? []
              : quran
                    .cast<
                      Map<
                        String,
                        dynamic
                      >
                    >(),
        ),
      );
    } catch (
      e,
      stackTrace
    ) {
      debugPrint(
        '[Chat] ERROR: $e',
      );
      debugPrint(
        '[Chat] Stack: $stackTrace',
      );

      String
      errorMsg = e
          .toString();
      String
      userMessage;

      if (errorMsg.contains(
            'Network error',
          ) ||
          errorMsg.contains(
            'Connection refused',
          )) {
        userMessage =
            "I'm sorry, I couldn't connect to the server. Please ensure the backend server is running at the correct IP address.\n\nTo fix this:\n1. Make sure the backend is running: python main.py\n2. Check your IP address in lib/app/core/config/app_config.dart\n3. Ensure your phone and computer are on the same WiFi";
      } else if (errorMsg
              .contains(
                'rate-limit',
              ) ||
          errorMsg.contains(
            'rate limit',
          )) {
        userMessage =
            "I'm sorry, the AI service is currently busy due to high demand. Please try again in a few moments.";
      } else {
        userMessage =
            "I'm sorry, I couldn't process your request right now. Please try again.\n\nError: $errorMsg";
      }

      messages.add(
        ChatMessage(
          text:
              userMessage,
          isUser:
              false,
        ),
      );
    } finally {
      isLoading
              .value =
          false;
    }
  }

  void
  startNewChat() {
    messages
        .clear();
    _sessionId =
        DateTime.now()
            .millisecondsSinceEpoch
            .toString();
    onInit(); // Re-add welcome message
  }
}
