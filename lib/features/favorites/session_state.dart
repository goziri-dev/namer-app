import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';

class SessionState extends ChangeNotifier {
  var favoriteWords = <WordPair>{};

  void toggleFavorite(WordPair pair) {
    if (favoriteWords.contains(pair)) {
      favoriteWords.remove(pair);
    } else {
      favoriteWords.add(pair);
    }
    notifyListeners();
  }
}
