import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Cultural Story & Community Traditions section renders on ExploreScreen, CulturalStoriesScreen, and ToolDetailScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(
      find.text('Cultural Stories & Community Traditions'),
      findsOneWidget,
    );

    // Open all Cultural Stories
    await tester.tap(find.text('View All'));
    await tester.pumpAndSettle();

    expect(find.text('Cultural Stories'), findsOneWidget);
    expect(find.text('Heritage & Community Traditions'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Read Craft Story'));
    await tester.pumpAndSettle();

    expect(
      find.text('Cultural Story & Community Traditions'),
      findsOneWidget,
    );
    expect(find.text('Community Traditions'), findsOneWidget);
  });
}
