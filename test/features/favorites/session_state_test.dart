import 'package:english_words/english_words.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:namer_app/features/favorites/session_state.dart';

void main() {
  test('SessionState notifies listeners after toggleFavorite', () {
    final sessionState = SessionState();
    var notifyCount = 0;
    sessionState.addListener(() => notifyCount++);

    final pair = WordPair('first', 'second');
    sessionState.toggleFavorite(pair);

    expect(notifyCount, 1);
    expect(sessionState.favoriteWords, contains(pair));

    sessionState.toggleFavorite(pair);

    expect(notifyCount, 2);
    expect(sessionState.favoriteWords.contains(pair), isFalse);
  });
}
