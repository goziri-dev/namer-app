// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:namer_app/pages/home/navigation_state.dart';

void navigateToScreen({
  required NavigationState navigationState,
  required int navigationScreenIndex,
}) {
  if (navigationScreenIndex < 0 ||
      navigationScreenIndex >= NavigationState.destinations.length) {
    return;
  }

  final tab = NavigationState.destinations[navigationScreenIndex].tab;
  if (navigationState.selected == tab) return;

  navigationState.selected = tab;
  navigationState.notifyListeners();
}
