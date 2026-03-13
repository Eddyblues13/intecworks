// Basic smoke test for IntecWorks app.

import 'package:flutter_test/flutter_test.dart';

import 'package:intecworks/main.dart';

void main() {
  testWidgets('App launches without crash', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const IntecWorksApp());
    await tester.pump();

    // Verify that the app renders without error.
    expect(find.byType(IntecWorksApp), findsOneWidget);
  });
}
