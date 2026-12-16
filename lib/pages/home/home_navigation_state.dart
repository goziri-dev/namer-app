import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/favorites_screen.dart';
import 'package:namer_app/features/generate_word/generate_word_screen.dart';

enum HomeTab { generate, favorites }

class HomeDestination {
  const HomeDestination({
    required this.tab,
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.screen,
  });

  final HomeTab tab;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final Widget screen;
}

class HomeNavigationState extends ChangeNotifier {
  static const destinations = [
    HomeDestination(
      tab: HomeTab.generate,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      label: 'Home',
      screen: GenerateWordScreen(),
    ),
    HomeDestination(
      tab: HomeTab.favorites,
      icon: Icons.favorite_outline,
      selectedIcon: Icons.favorite,
      label: 'Favorites',
      screen: FavoritesScreen(),
    ),
  ];

  HomeTab selected = HomeTab.generate;

  int get selectedIndex => selected.index;

  Widget get selectedScreen => destinations[selectedIndex].screen;
}
