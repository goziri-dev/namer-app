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
      providers: [ChangeNotifierProvider(create: (_) => WordState())],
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

    return Scaffold(
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Text('A random AWESOME idea'),
          Text(wordState.current.asPascalCase),
          ElevatedButton(
            onPressed: () {
              wordState.getNext();
            },
            child: Text('Next'),
          ),
        ],
      ),
    );
  }
}
