import 'package:english_words/english_words.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:namer_app/features/favorites/favourites_state.dart';

void main() {
  test('SessionState notifies listeners after toggleFavorite', () {
    final sessionState = FavoritesState();
    var notifyCount = 0;
    sessionState.addListener(() => notifyCount++);

    final pair = WordPair('first', 'second');
    sessionState.toggleFavoriteWord(pair);

    expect(notifyCount, 1);
    expect(sessionState.words, contains(pair));

    sessionState.toggleFavoriteWord(pair);

    expect(notifyCount, 2);
    expect(sessionState.words.contains(pair), isFalse);
  });
}
