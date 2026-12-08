import 'package:flutter_test/flutter_test.dart';

import 'package:azkar/main.dart';

void main() {
  testWidgets('AzkarApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AzkarApp());

    // Verify that our app displays 'السلام عليكم'.
    expect(find.text('السلام عليكم'), findsOneWidget);
  });
}
