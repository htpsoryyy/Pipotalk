// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_projek/main.dart';

void main() {
  testWidgets('Chat app basic test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our chat app loads correctly.
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Groups'), findsOneWidget);

    // Verify that some chat items are displayed
    expect(find.text('Abi'), findsOneWidget);
    expect(find.text('Chika'), findsOneWidget);
  });
}
