import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/app.dart';

void main() {
  testWidgets('clicking Like toggles favorite', (tester) async {
    await tester.pumpWidget(const App());

    final likeButton = find.widgetWithText(ElevatedButton, 'Like');
    Finder likeIcon(IconData icon) =>
        find.descendant(of: likeButton, matching: find.byIcon(icon));

    expect(likeIcon(Icons.favorite_outline), findsOneWidget);
    expect(likeIcon(Icons.favorite), findsNothing);

    await tester.tap(likeButton);
    await tester.pump();

    expect(likeIcon(Icons.favorite), findsOneWidget);
    expect(likeIcon(Icons.favorite_outline), findsNothing);

    await tester.tap(likeButton);
    await tester.pump();

    expect(likeIcon(Icons.favorite_outline), findsOneWidget);
    expect(likeIcon(Icons.favorite), findsNothing);
  });
}
