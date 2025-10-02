import 'package:flutter_chat_types/flutter_chat_types.dart';
import 'package:gemini_app/config/gemini/gemini_impl.dart';
import 'package:gemini_app/presentation/providers/chat/is_gemini_writting.dart';
import 'package:gemini_app/presentation/providers/user/user_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'basic_chat_provider.g.dart';

@riverpod
class BasicChat extends _$BasicChat {
  final geminiImpl = GeminiImpl();

  @override
  List<Message> build() {
    return [];
  }

  void addMessage({
    required PartialText partialText,
    required User user,
    List<XFile> images = const [],
  }) {
    if (images.isNotEmpty) {
      _addTextMessageWithImages(
        partialText: partialText,
        user: user,
        images: images,
      );
      return;
    }
    _addTextMessage(partialText: partialText, user: user);
  }

  void _addTextMessage({required PartialText partialText, required User user}) {
    _createTextMessage(partialText.text, user);
    _geminiTextResponseStream(partialText.text);
  }

  Future<void> _addTextMessageWithImages({
    required PartialText partialText,
    required User user,
    required List<XFile> images,
  }) async {
    for (final file in images) {
      _createImageMessage(file, user);
    }
    await Future.delayed(Duration(milliseconds: 10));
    _createTextMessage(partialText.text, user);
    _geminiTextResponseStream(partialText.text, images: images);
  }

  void _geminiTextResponse(String prompt) async {
    final isGeminiWritting = ref.read(isGeminiWrittingProvider.notifier);
    final geminiUser = ref.read(geminiUserProvider);
    isGeminiWritting.setIsWritting();

    final textResponse = await geminiImpl.getResponse(prompt);
    isGeminiWritting.setIsNotWritting();

    _createTextMessage(textResponse, geminiUser);
  }

  void _geminiTextResponseStream(
    String prompt, {
    List<XFile> images = const [],
  }) async {
    //final isGeminiWritting = ref.read(isGeminiWrittingProvider.notifier);
    final geminiUser = ref.read(geminiUserProvider);
    //isGeminiWritting.setIsWritting();
    _createTextMessage("Gemini esta pensando...", geminiUser);
    geminiImpl.getResponseStream(prompt, images).listen((responseText) {
      if (responseText.isEmpty) return;

      final updatedMessages = [...state];
      final updatedMessage = (updatedMessages.first as TextMessage).copyWith(
        text: responseText,
      );

      updatedMessages[0] = updatedMessage;
      state = updatedMessages;
    });
    //isGeminiWritting.setIsNotWritting();

    //_createTextMessage(textResponse, geminiUser);
  }

  //Helper Methods
  void _createTextMessage(String text, User user) {
    final message = TextMessage(
      author: user,
      id: Uuid().v4(),
      text: text,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );
    state = [message, ...state];
  }

  Future<void> _createImageMessage(XFile file, User user) async {
    final message = ImageMessage(
      author: user,
      id: Uuid().v4(),
      name: file.name,
      uri: file.path,
      size: await file.length(),
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );
    state = [message, ...state];
  }
}
