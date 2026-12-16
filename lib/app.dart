import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favorites_states.dart';
import 'package:namer_app/features/generate_word/word_state.dart';
import 'package:namer_app/pages/home/home_page.dart';
import 'package:namer_app/pages/home/home_navigation_state.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesState()),
        ChangeNotifierProvider(create: (_) => WordState()),
        ChangeNotifierProvider(create: (_) => HomeNavigationState()),
      ],
      child: MaterialApp(
        title: 'Namer App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        home: const HomePage(),
      ),
    );
  }
}
