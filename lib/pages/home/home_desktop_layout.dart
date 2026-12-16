import 'package:material_ui/material_ui.dart';
import 'package:namer_app/pages/home/home_navigation_state.dart';
import 'package:namer_app/pages/home/navigate_to_screen.dart';
import 'package:provider/provider.dart';

class HomeDesktopLayout extends StatelessWidget {
  const HomeDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final navigation = context.watch<HomeNavigationState>();

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: navigation.selectedIndex,
            onDestinationSelected: (index) => navigateToScreen(
              homeNavigationState: navigation,
              navigationScreenIndex: index,
            ),
            labelType: NavigationRailLabelType.all,
            destinations: [
              for (final destination in HomeNavigationState.destinations)
                NavigationRailDestination(
                  icon: Icon(destination.icon),
                  selectedIcon: Icon(destination.selectedIcon),
                  label: Text(destination.label),
                ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: navigation.selectedScreen),
        ],
      ),
    );
  }
}
