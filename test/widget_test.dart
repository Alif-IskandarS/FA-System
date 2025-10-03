// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_8/main.dart';

void main() {
  testWidgets('Attendance app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AttendanceApp());

    // Verify that the home screen is displayed
    expect(find.text('Face Attendance System'), findsOneWidget);

    // Verify that the main buttons are present
    expect(find.text('Check In'), findsOneWidget);
    expect(find.text('Check Out'), findsOneWidget);
    expect(find.text('View History'), findsOneWidget);
    expect(find.text('View Summary'), findsOneWidget);
  });
}
