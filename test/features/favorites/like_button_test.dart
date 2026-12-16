import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:namer_app/app.dart';

void main() {
  testWidgets('clicking Like toggles favorite', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_outline), findsNothing);

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);
  });
}
