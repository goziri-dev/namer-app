import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favorites_states.dart';
import 'package:namer_app/features/favorites/toggle_favorite_word.dart';
import 'package:namer_app/features/generate_word/word_state.dart';
import 'package:namer_app/pages/home/home_page.dart';
import 'package:namer_app/pages/home/home_navigation_state.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('MyHomePage rebuilds after SessionState notifies', (
    tester,
  ) async {
    final favoritesStates = FavoritesState();
    final wordState = WordState();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FavoritesState>.value(value: favoritesStates),
          ChangeNotifierProvider<WordState>.value(value: wordState),
          ChangeNotifierProvider(create: (_) => HomeNavigationState()),
        ],
        child: const MaterialApp(home: HomePage()),
      ),
    );

    final likeButton = find.widgetWithText(ElevatedButton, 'Like');
    expect(
      find.descendant(
        of: likeButton,
        matching: find.byIcon(Icons.favorite_outline),
      ),
      findsOneWidget,
    );

    toggleFavoriteWord(
      favoritesStates: favoritesStates,
      word: wordState.current,
    );
    await tester.pump();

    expect(
      find.descendant(of: likeButton, matching: find.byIcon(Icons.favorite)),
      findsOneWidget,
    );
  });
}
