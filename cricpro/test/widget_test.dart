import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cricpro/main.dart';

void main() {
  testWidgets('Placeholder home screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: CricProApp()));

    // Verify that our welcome text is present.
    expect(find.text('Welcome to CricPro'), findsOneWidget);
  });
}
