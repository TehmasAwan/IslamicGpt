import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:islamicgpt/app/theme/app_colors.dart';
import 'package:islamicgpt/shared/widgets/chat_bubble.dart';
import 'package:islamicgpt/shared/widgets/typing_indicator.dart';
import 'package:islamicgpt/features/chat/controller/chat_controller.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.put(ChatController());
    final textController = TextEditingController();
    final scrollController = ScrollController();

    void scrollToBottom() {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }

    void sendMessage() {
      final text = textController.text.trim();
      if (text.isEmpty) return;
      textController.clear();
      controller.sendMessage(text);
      scrollToBottom();
    }

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          // Gradient header
          Container(
            decoration: const BoxDecoration(gradient: AppColors.purpleGradient),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 20.h),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'IslamGPT AI',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Ask me anything about Islam',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // New chat button
                    GestureDetector(
                      onTap: () => controller.startNewChat(),
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          Icons.add_comment_rounded,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // Online badge
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.success.withOpacity(0.4),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6.w,
                            height: 6.w,
                            decoration: const BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Online',
                            style: TextStyle(
                              color: AppColors.success,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Suggestion chips
          _buildSuggestionChips(controller, textController, sendMessage),

          // Messages list
          Expanded(
            child: Obx(() {
              // Auto-scroll when new messages arrive
              WidgetsBinding.instance.addPostFrameCallback(
                (_) => scrollToBottom(),
              );
              return ListView.builder(
                controller: scrollController,
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                itemCount:
                    controller.messages.length +
                    (controller.isLoading.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == controller.messages.length &&
                      controller.isLoading.value) {
                    return const TypingIndicator().animate().fadeIn(
                      duration: 300.ms,
                    );
                  }

                  final message = controller.messages[index];
                  return ChatBubble(text: message.text, isUser: message.isUser)
                      .animate()
                      .fadeIn(duration: 300.ms)
                      .slideX(begin: message.isUser ? 0.1 : -0.1);
                },
              );
            }),
          ),

          // Input bar
          _buildInputBar(isDark, textController, sendMessage),
        ],
      ),
    );
  }

  Widget _buildSuggestionChips(
    ChatController controller,
    TextEditingController textController,
    VoidCallback sendMessage,
  ) {
    final suggestions = [
      '📖 Tell me about Prophet Muhammad ﷺ',
      '🕌 Five pillars of Islam',
      '🤲 Importance of Dua',
      '📿 What is Zakat?',
    ];

    return Container(
      height: 44.h,
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: suggestions.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return GestureDetector(
            onTap: () {
              textController.text = suggestions[index];
              sendMessage();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.purple.withOpacity(0.15)
                    : AppColors.purple.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: AppColors.purple.withOpacity(0.2)),
              ),
              child: Text(
                suggestions[index],
                style: TextStyle(
                  color: isDark ? AppColors.darkTextPrimary : AppColors.purple,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputBar(
    bool isDark,
    TextEditingController textController,
    VoidCallback sendMessage,
  ) {
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 0),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurfaceVariant
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(
                    color: isDark
                        ? Colors.white12
                        : AppColors.purple.withOpacity(0.1),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: TextField(
                    controller: textController,
                    onSubmitted: (_) => sendMessage(),
                    textInputAction: TextInputAction.send,
                    decoration: InputDecoration(
                      hintText: 'Ask about Islam, Prophets, Quran...',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintStyle: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13.sp,
                      ),
                    ),
                    style: TextStyle(
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: sendMessage,
              child: Container(
                width: 48.h,
                height: 48.h,
                decoration: BoxDecoration(
                  gradient: AppColors.purpleGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.purple.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
