import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Interactive timeline allows switching tools and stepping through eras',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Interactive Historical Timeline'));
    await tester.pumpAndSettle();

    expect(find.text('Historical Timeline'), findsOneWidget);
    expect(find.text('Stage 1 of 4'), findsOneWidget);
    expect(find.text('Yariganna Spear-Shaped Scraper'), findsWidgets);

    // Step to next era
    await tester.tap(find.byTooltip('Next era'));
    await tester.pumpAndSettle();

    expect(find.text('Stage 2 of 4'), findsOneWidget);
    expect(find.text('Introduction of Block-Bodied Planes'), findsWidgets);

    // Switch selected tool
    await tester.tap(find.text('Backstrap Loom'));
    await tester.pumpAndSettle();

    expect(find.text('Stage 1 of 4'), findsOneWidget);
    expect(find.text('Early Bast-Fiber Tension Frames'), findsWidgets);
  });
}
