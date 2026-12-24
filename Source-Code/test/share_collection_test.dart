import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Users can share a saved collection in Plain Text or Markdown and copy it',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    // Bookmark a tool
    await tester.tap(find.byTooltip('Bookmark tool').first);
    await tester.pumpAndSettle();

    // Open Saved tab
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    // Open Share Collection sheet
    await tester.tap(find.byTooltip('Share collection'));
    await tester.pumpAndSettle();

    expect(find.text('Share "All Bookmarked Tools"'), findsOneWidget);
    expect(find.text('Plain Text'), findsOneWidget);
    expect(find.text('Markdown'), findsOneWidget);
    expect(find.textContaining('Japanese Kanna Plane'), findsWidgets);

    // Switch to Markdown format
    await tester.tap(find.text('Markdown'));
    await tester.pumpAndSettle();

    expect(find.textContaining('# Toolora Collection:'), findsOneWidget);

    // Copy to clipboard
    await tester.tap(find.text('Copy to Clipboard'));
    await tester.pumpAndSettle();

    expect(find.text('Collection copied to clipboard'), findsOneWidget);
  });
}
