import 'package:flutter_test/flutter_test.dart';

import 'package:namer_app/app.dart';

void main() {
  testWidgets('App shows Like and Next', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Like'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });
}
