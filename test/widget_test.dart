// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:profil_diri/main.dart';

void main() {
  testWidgets('Home page has See More button', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify the presence of the 'See More' button
    expect(find.text('See More'), findsOneWidget);

    // Verify the presence of the CircleAvatar widget (profile photo)
    expect(find.byType(CircleAvatar), findsOneWidget);
    
    // Verify the presence of SMK Wikrama text
    expect(find.text('SMK Wikrama'), findsOneWidget);
  });
}
