// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:namer_app/pages/home/home_navigation_state.dart';

void navigateToScreen({
  required HomeNavigationState homeNavigationState,
  required int navigationScreenIndex,
}) {
  if (navigationScreenIndex < 0 ||
      navigationScreenIndex >= HomeNavigationState.destinations.length) {
    return;
  }

  final tab = HomeNavigationState.destinations[navigationScreenIndex].tab;
  if (homeNavigationState.selected == tab) return;

  homeNavigationState.selected = tab;
  homeNavigationState.notifyListeners();
}
