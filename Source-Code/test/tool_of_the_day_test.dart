import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';
import 'package:toolora/widgets/tool_of_the_day_card.dart';

void main() {
  testWidgets(
      'Tool of the Day feature highlights a tool and recommended related content',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            children: [
              ToolOfTheDayCard(date: DateTime(2026, 1, 1)),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Tool of the Day'), findsOneWidget);
    expect(find.text('Japanese Kanna Plane'), findsOneWidget);
    expect(find.text('Recommended Related Content'), findsOneWidget);
    expect(find.text('Safe Use Guide'), findsOneWidget);
    expect(find.text('Historical Timeline'), findsOneWidget);

    await tester.tap(find.text('Historical Timeline'));
    await tester.pumpAndSettle();

    expect(find.text('Historical Timeline'), findsWidgets);
  });

  testWidgets('ExploreScreen displays Tool of the Day',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Tool of the Day'), findsOneWidget);
    expect(find.text('Recommended Related Content'), findsOneWidget);
  });
}
