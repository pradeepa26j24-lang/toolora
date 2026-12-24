import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Learner profile displays saved tools, learning progress, quiz scores, and favourite categories',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.byTooltip('Learner profile'));
    await tester.pumpAndSettle();

    expect(find.text('Learner Profile'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('Tools Explored'), findsOneWidget);
    expect(find.text('Articles Read'), findsOneWidget);
    expect(find.text('Quiz Scores'), findsOneWidget);
    expect(find.text('Saved Tools'), findsOneWidget);
    expect(find.text('Favourite Categories'), findsOneWidget);

    // Toggle a favourite category
    await tester.tap(find.text('Weaving'));
    await tester.pumpAndSettle();
    expect(find.byType(FilterChip), findsNWidgets(6));
  });
}
