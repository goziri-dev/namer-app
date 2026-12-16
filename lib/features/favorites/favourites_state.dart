import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesState extends ChangeNotifier {
  var words = <WordPair>{};

  void toggleFavoriteWord(WordPair pair) {
    if (words.contains(pair)) {
      words.remove(pair);
    } else {
      words.add(pair);
    }
    notifyListeners();
  }
}
