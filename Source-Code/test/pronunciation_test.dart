import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Audio pronunciation support renders on ToolDetailScreen and GlossaryScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    // Open tool detail page and verify phonetic guide + Listen button
    await tester.tap(find.text('Read Craft Story'));
    await tester.pumpAndSettle();

    expect(find.text('/KAHN-nah/'), findsOneWidget);
    expect(find.text('Listen'), findsOneWidget);

    await tester.tap(find.text('Listen'));
    await tester.pump();
    expect(find.text('Playing'), findsOneWidget);

    // Wait out the 1200ms timer cleanly
    await tester.pump(const Duration(milliseconds: 1300));

    // Return to Explore and open Pronunciation & Regional Terms glossary
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pronunciation & Regional Terms'));
    await tester.pumpAndSettle();

    expect(find.text('Regional Terminology & Pronunciation'), findsOneWidget);
    expect(find.text('Regional Craft Terms'), findsOneWidget);
    expect(find.text('Tejolote'), findsOneWidget);
  });
}
