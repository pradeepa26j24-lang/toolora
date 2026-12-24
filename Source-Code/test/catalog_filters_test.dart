import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Catalog filter sheet exposes Tool Type, Origin, Era, Material, and Usage options',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Catalog'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();

    expect(find.text('Filter Traditional Tools'), findsOneWidget);
    expect(find.text('Tool Type'), findsOneWidget);
    expect(find.text('Origin'), findsOneWidget);
    expect(find.text('Era'), findsOneWidget);
    expect(find.text('Material'), findsOneWidget);
    expect(find.text('Usage'), findsOneWidget);

    // Filter by Material -> Basalt Volcanic Stone
    await tester.tap(find.text('All Materials'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Basalt Volcanic Stone').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Apply Filters'));
    await tester.pumpAndSettle();

    expect(find.text('Volcanic Stone Molcajete'), findsOneWidget);
    expect(find.text('1 tool found'), findsOneWidget);
  });
}
