import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';
import 'package:toolora/models/craft_category.dart';

void main() {
  testWidgets('Home screen renders Toolora title and all six craft categories',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Toolora'), findsOneWidget);
    expect(find.text('Craft Categories'), findsOneWidget);

    for (final category in CraftCategory.values) {
      expect(find.text(category.label), findsOneWidget);
    }

    expect(find.text('Curated Traditional Tools'), findsOneWidget);
  });

  testWidgets('Tapping a category card filters the tools list',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Weaving'));
    await tester.pumpAndSettle();

    expect(find.text('Weaving Tools'), findsOneWidget);
    expect(find.text('Backstrap Loom'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
  });
}
