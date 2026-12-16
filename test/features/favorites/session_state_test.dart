import 'package:english_words/english_words.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:namer_app/features/favorites/favorites_states.dart';
import 'package:namer_app/features/favorites/toggle_favorite_word.dart';

void main() {
  test('SessionState notifies listeners after toggleFavorite', () {
    final favoritesStates = FavoritesState();
    var notifyCount = 0;
    favoritesStates.addListener(() => notifyCount++);

    final pair = WordPair('first', 'second');
    toggleFavoriteWord(favoritesStates: favoritesStates, word: pair);

    expect(notifyCount, 1);
    expect(favoritesStates.words, contains(pair));

    toggleFavoriteWord(favoritesStates: favoritesStates, word: pair);

    expect(notifyCount, 2);
    expect(favoritesStates.words.contains(pair), isFalse);
  });
}
