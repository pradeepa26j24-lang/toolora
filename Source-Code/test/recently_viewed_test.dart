import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Viewing a tool records it in Recently Viewed on Explore and Saved screens',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Recently Viewed'), findsNothing);

    // Open a tool detail page
    await tester.tap(find.text('Read Craft Story'));
    await tester.pumpAndSettle();

    // Return to Explore
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Recently Viewed'), findsOneWidget);

    // Check Saved tab also displays Recently Viewed with Clear action
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Recently Viewed'), findsOneWidget);
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();

    expect(find.text('Recently Viewed'), findsNothing);
  });
}
