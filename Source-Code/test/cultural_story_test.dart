import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Cultural Story & Community Traditions section renders on ExploreScreen and ToolDetailScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(
      find.text('Cultural Stories & Community Traditions'),
      findsOneWidget,
    );

    await tester.tap(find.text('Read Craft Story'));
    await tester.pumpAndSettle();

    expect(
      find.text('Cultural Story & Community Traditions'),
      findsOneWidget,
    );
    expect(find.text('Community Traditions'), findsOneWidget);
  });
}
