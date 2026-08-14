// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:lost_and_found/main.dart';
import 'package:flutter/material.dart';

const Color lostColor = Color(0xFF1565C0);   // deep blue — "Lost"
const Color foundColor = Color(0xFF29B6F6);  // lighter sky blue — "Found"
const Color lostBg = Color(0xFFE3F2FD);      // pale blue background for Lost chip
const Color foundBg = Color(0xFFE1F5FE);     // pale cyan background for Found chip

void main() => runApp(MyApp());

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
