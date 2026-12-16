import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favorites_states.dart';
import 'package:namer_app/features/favorites/toggle_favorite_word.dart';
import 'package:provider/provider.dart';

class LikeButton extends StatelessWidget {
  const LikeButton({super.key, required this.pair});

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final favoritesStates = context.watch<FavoritesState>();
    final isFavorite = favoritesStates.words.contains(pair);

    return ElevatedButton.icon(
      onPressed: () {
        toggleFavoriteWord(favoritesStates: favoritesStates, word: pair);
      },
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_outline),
      label: const Text('Like'),
    );
  }
}
