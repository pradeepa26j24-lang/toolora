import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'CompareScreen displays two or more traditional tools side by side and lets users add more',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Compare Traditional Tools'));
    await tester.pumpAndSettle();

    expect(find.text('Compare Tools'), findsOneWidget);
    expect(find.text('Side-by-Side Tool Comparison'), findsOneWidget);
    expect(find.text('Japanese Kanna Plane'), findsWidgets);
    expect(find.text('Volcanic Stone Molcajete'), findsWidgets);
    expect(find.text('Region of Origin'), findsNWidgets(2));

    // Add a 3rd tool to compare
    await tester.tap(find.text('Add Tool').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Backstrap Loom'));
    await tester.pumpAndSettle();

    expect(find.text('Backstrap Loom'), findsWidgets);
    expect(find.text('Region of Origin'), findsNWidgets(3));
  });
}
