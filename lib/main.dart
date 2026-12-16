import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  // instruct flutter to run the root widget defined in MyApp
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionState()),
        ChangeNotifierProvider(create: (_) => WordState()),
      ],
      child: MaterialApp(
        title: 'Namer App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        home: const MyHomePage(),
      ),
    );
  }
}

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

class WordState extends ChangeNotifier {
  var current = WordPair.random();

  void getNext() {
    current = WordPair.random();
    notifyListeners();
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var wordState = context.watch<WordState>();
    var sessionState = context.watch<SessionState>();
    final isFavorite = sessionState.favoriteWords.contains(wordState.current);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BigCard(pair: wordState.current),
            SizedBox(height: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    sessionState.toggleFavorite(wordState.current);
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_outline,
                  ),
                  label: Text('Like'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    wordState.getNext();
                  },
                  child: Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({super.key, required this.pair});

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return Card(
      color: theme.colorScheme.primary,
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text.rich(
          TextSpan(
            style: style,
            children: [
              TextSpan(
                text: pair.first,
                style: const TextStyle(fontWeight: FontWeight.w300),
              ),
              TextSpan(
                text: pair.second,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          semanticsLabel: '${pair.first} ${pair.second}',
        ),
      ),
    );
  }
}
