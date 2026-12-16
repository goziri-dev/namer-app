import 'package:english_words/english_words.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/main.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('clicking Like toggles favorite', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_outline), findsNothing);

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);
  });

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

  testWidgets('MyHomePage rebuilds after SessionState notifies', (
    tester,
  ) async {
    final sessionState = SessionState();
    final wordState = WordState();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SessionState>.value(value: sessionState),
          ChangeNotifierProvider<WordState>.value(value: wordState),
        ],
        child: const MaterialApp(home: MyHomePage()),
      ),
    );

    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);

    sessionState.toggleFavorite(wordState.current);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
