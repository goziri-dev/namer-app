import 'package:material_ui/material_ui.dart';
import 'package:namer_app/pages/home/navigation_state.dart';
import 'package:namer_app/pages/home/navigate_to_screen.dart';
import 'package:provider/provider.dart';

class HomeMobileLayout extends StatelessWidget {
  const HomeMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final navigation = context.watch<NavigationState>();

    return Scaffold(
      body: navigation.selectedScreen,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigation.selectedIndex,
        onDestinationSelected: (index) => navigateToScreen(
          navigationState: navigation,
          navigationScreenIndex: index,
        ),
        destinations: [
          for (final destination in NavigationState.destinations)
            NavigationDestination(
              icon: Icon(destination.icon),
              selectedIcon: Icon(destination.selectedIcon),
              label: destination.label,
            ),
        ],
      ),
    );
  }
}
