import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gemini_app/presentation/providers/chat/chat_with_context.dart';
import 'package:gemini_app/presentation/providers/user/user_provider.dart';
import 'package:gemini_app/presentation/widgets/chat/custom_button_input.dart';

class ChatContextScreen extends ConsumerStatefulWidget {
  const ChatContextScreen({super.key});

  @override
  ConsumerState<ChatContextScreen> createState() {
    return _BasicPromptState();
  }
}

class _BasicPromptState extends ConsumerState<ChatContextScreen> {
  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final chatMessage = ref.watch(chatWithContextProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("Chat")),
      body: Chat(
        messages: chatMessage,
        onSendPressed: (types.PartialText text) {},
        user: user,
        showUserNames: true,
        theme: DarkChatTheme(),
        customBottomWidget: CustomBottomInput(
          onSend: (text, {images = const []}) {
            ref
                .read(chatWithContextProvider.notifier)
                .addMessage(partialText: text, user: user, images: images);
          },
        ),
      ),
    );
  }
}
