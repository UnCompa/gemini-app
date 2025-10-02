import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gemini_app/presentation/providers/chat/basic_chat_provider.dart';
import 'package:gemini_app/presentation/providers/chat/is_gemini_writting.dart';
import 'package:gemini_app/presentation/providers/user/user_provider.dart';
import 'package:gemini_app/presentation/widgets/chat/custom_button_input.dart';

class BasicPromptScreen extends ConsumerStatefulWidget {
  const BasicPromptScreen({super.key});

  @override
  ConsumerState<BasicPromptScreen> createState() {
    return _BasicPromptState();
  }
}

class _BasicPromptState extends ConsumerState<BasicPromptScreen> {
  @override
  Widget build(BuildContext context) {
    final geminiUser = ref.watch(geminiUserProvider);
    final user = ref.watch(userProvider);
    final isGeminiWritting = ref.watch(isGeminiWrittingProvider);
    final chatMessage = ref.watch(basicChatProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("Prompt Básico")),
      body: Chat(
        messages: chatMessage,
        onSendPressed: (types.PartialText text) {
          /* ref
              .read(basicChatProvider.notifier)
              .addMessage(partialText: text, user: user); */
        },
        user: user,
        //showUserAvatars: true,
        showUserNames: true,
        theme: DarkChatTheme(),
        customBottomWidget: CustomBottomInput(
          onSend: (text, {images = const []}) {
            ref
                .read(basicChatProvider.notifier)
                .addMessage(partialText: text, user: user, images: images);
          },
        ),
        /* onAttachmentPressed: () async {
          ImagePicker picker = ImagePicker();
          final List<XFile> images = await picker.pickMultiImage(limit: 4);

          if (images.isEmpty) return;
          print(images);
        }, */
        typingIndicatorOptions: TypingIndicatorOptions(
          typingUsers: isGeminiWritting ? [geminiUser] : [],
          customTypingWidget: const Center(
            child: Text("Gemini esta pensando..."),
          ),
        ),
      ),
    );
  }
}
