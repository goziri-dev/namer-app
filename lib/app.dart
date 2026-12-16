import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/session_state.dart';
import 'package:namer_app/features/generate_word/word_state.dart';
import 'package:namer_app/home_page.dart';
import 'package:provider/provider.dart';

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
