import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favourites_state.dart';
import 'package:namer_app/features/generate_word/word_state.dart';
import 'package:namer_app/home_page.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('MyHomePage rebuilds after SessionState notifies', (
    tester,
  ) async {
    final sessionState = FavoritesState();
    final wordState = WordState();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FavoritesState>.value(value: sessionState),
          ChangeNotifierProvider<WordState>.value(value: wordState),
        ],
        child: const MaterialApp(home: MyHomePage()),
      ),
    );

    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);

    sessionState.toggleFavoriteWord(wordState.current);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
