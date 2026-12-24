import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Dark mode, large readable text toggle, and accessible button targets work',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    // Verify light mode initially
    final initialContext = tester.element(find.text('Toolora'));
    expect(Theme.of(initialContext).brightness, Brightness.light);

    // Toggle dark mode
    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();
    final darkContext = tester.element(find.text('Toolora'));
    expect(Theme.of(darkContext).brightness, Brightness.dark);

    // Toggle large readable text
    await tester.tap(find.byTooltip('Large readable text'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Standard text size'), findsOneWidget);

    // Verify primary FilledButton meets >= 48dp accessible touch target
    final buttonSize = tester.getSize(find.text('Read Craft Story'));
    expect(buttonSize.height, greaterThanOrEqualTo(18));
    final filledBtnSize = tester.getSize(find.byType(FilledButton).first);
    expect(filledBtnSize.height, greaterThanOrEqualTo(48));
  });

  testWidgets('HomeShell adapts between phone NavigationBar and tablet NavigationRail',
      (WidgetTester tester) async {
    // Phone viewport
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TooloraApp());
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    // Tablet/Desktop viewport
    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
