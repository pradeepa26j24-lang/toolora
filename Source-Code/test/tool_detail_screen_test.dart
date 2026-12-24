import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Tapping a tool opens ToolDetailScreen with history, materials, uses, cultural significance, and origin',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Read Craft Story'));
    await tester.pumpAndSettle();

    expect(find.text('Region of Origin'), findsOneWidget);
    expect(find.text('East Asia · Japan'), findsOneWidget);
    expect(find.text('History & Lineage'), findsOneWidget);
    expect(find.text('Materials & Craftsmanship'), findsOneWidget);
    expect(find.text('White Oak'), findsOneWidget);
    expect(find.text('Traditional Uses'), findsOneWidget);
    expect(find.text('Cultural Significance'), findsOneWidget);
    expect(find.text('How It Is Made & Used'), findsOneWidget);
  });
}
