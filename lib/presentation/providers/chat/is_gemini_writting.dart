import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_gemini_writting.g.dart';

@riverpod
class IsGeminiWritting extends _$IsGeminiWritting {
  @override
  bool build() => false;

  void setIsWritting() {
    state = true;
  }

  void setIsNotWritting() {
    state = false;
  }
}
