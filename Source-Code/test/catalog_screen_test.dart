import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Catalog directory searches tools by name, category, origin, and purpose',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Catalog'));
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    // Search by name
    await tester.enterText(searchField, 'Molcajete');
    await tester.pumpAndSettle();
    expect(find.text('Volcanic Stone Molcajete'), findsOneWidget);

    // Search by origin
    await tester.enterText(searchField, 'Maghreb');
    await tester.pumpAndSettle();
    expect(find.text('Earthenware Tagine Pot'), findsOneWidget);

    // Search by purpose
    await tester.enterText(searchField, 'chaff');
    await tester.pumpAndSettle();
    expect(find.text('Woven Winnowing Basket'), findsOneWidget);

    // Search by category
    await tester.enterText(searchField, 'Metalwork');
    await tester.pumpAndSettle();
    expect(find.text('Double-Chamber Forge Bellows'), findsOneWidget);
  });
}
