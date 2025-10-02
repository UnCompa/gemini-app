import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'user_provider.g.dart';

@riverpod
types.User geminiUser(Ref ref) {
  final geminiUser = types.User(
    id: Uuid().v4(),
    firstName: "Gemini",
    imageUrl: "https://picsum.photos/200",
  );
  return geminiUser;
}

@riverpod
types.User user(Ref ref) {
  final user = types.User(
    id: Uuid().v4(),
    firstName: "Brandon",
    imageUrl: "https://picsum.photos/200",
  );
  return user;
}
