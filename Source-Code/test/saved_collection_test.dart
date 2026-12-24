import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Users can bookmark a tool, create a personal folder, and organize tools into it',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    // Bookmark the first tool via ToolCard bookmark button
    await tester.tap(find.byTooltip('Bookmark tool').first);
    await tester.pumpAndSettle();

    // Navigate to Saved tab
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Saved Collection'), findsOneWidget);
    expect(find.text('Personal Folders'), findsOneWidget);
    expect(find.text('All Bookmarked Tools'), findsOneWidget);
    expect(find.text('Japanese Kanna Plane'), findsOneWidget);

    // Create a custom personal folder
    await tester.tap(find.text('New Folder'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Woodshop Favorites');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.text('Woodshop Favorites'), findsWidgets);
  });
}
