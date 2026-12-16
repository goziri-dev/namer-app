import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favourites_state.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesState>();

    if (favorites.words.isEmpty) {
      return const Center(child: Text('No favorites yet.'));
    }

    return ListView(
      children: [
        for (final pair in favorites.words)
          ListTile(title: Text(pair.asLowerCase)),
      ],
    );
  }
}
