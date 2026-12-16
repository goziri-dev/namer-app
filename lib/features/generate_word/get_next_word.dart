// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:english_words/english_words.dart';
import 'package:namer_app/features/generate_word/word_state.dart';

void getNextWord({required WordState wordState}) {
  wordState.current = WordPair.random();
  wordState.notifyListeners();
}
