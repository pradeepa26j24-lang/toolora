import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Safe & Correct Use Guide displays safety checklist and step-by-step instructions',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Safe & Correct Use Guides'));
    await tester.pumpAndSettle();

    expect(find.text('Safe & Correct Use Guide'), findsOneWidget);
    expect(find.text('Pre-Use Safety Checklist'), findsOneWidget);
    expect(find.text('Step 1 of 4'), findsOneWidget);
    expect(find.text('Inspect & Seat the Blade'), findsWidgets);

    // Check off first safety item
    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.pumpAndSettle();

    // Advance to Step 2
    await tester.tap(find.text('Next Step'));
    await tester.pumpAndSettle();

    expect(find.text('Step 2 of 4'), findsOneWidget);
    expect(find.text('Position Your Stance'), findsWidgets);

    // Switch to another tool guide
    await tester.tap(find.text('Crescent Harvest Sickle'));
    await tester.pumpAndSettle();

    expect(find.text('Step 1 of 3'), findsOneWidget);
    expect(find.text('Gather Stalks Above the Cut Line'), findsWidgets);
  });
}
