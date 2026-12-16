import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favourites_state.dart';
import 'package:provider/provider.dart';

class LikeButton extends StatelessWidget {
  const LikeButton({super.key, required this.pair});

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final sessionState = context.watch<FavoritesState>();
    final isFavorite = sessionState.words.contains(pair);

    return ElevatedButton.icon(
      onPressed: () {
        sessionState.toggleFavoriteWord(pair);
      },
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_outline),
      label: const Text('Like'),
    );
  }
}
