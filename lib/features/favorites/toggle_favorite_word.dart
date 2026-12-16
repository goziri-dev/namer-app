// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:english_words/english_words.dart';
import 'package:namer_app/features/favorites/favorites_states.dart';

void toggleFavoriteWord({
  required FavoritesState favoritesStates,
  required WordPair word,
}) {
  if (favoritesStates.words.contains(word)) {
    favoritesStates.words.remove(word);
  } else {
    favoritesStates.words.add(word);
  }
  favoritesStates.notifyListeners();
}
