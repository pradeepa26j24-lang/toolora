import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'DailyLearningCardWidget renders one traditional tool, interesting fact, and short description',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Daily Learning Card'), findsOneWidget);
    expect(find.textContaining('Interesting Fact:'), findsOneWidget);
    expect(find.text('Explore Tool'), findsOneWidget);

    // Cycle to next daily card
    await tester.tap(find.byTooltip('Next daily card'));
    await tester.pumpAndSettle();

    expect(find.text('Daily Learning Card'), findsOneWidget);
    expect(find.textContaining('Interesting Fact:'), findsOneWidget);
  });
}
