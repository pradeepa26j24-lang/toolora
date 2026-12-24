import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';
import 'package:toolora/widgets/toolora_app_icon.dart';

void main() {
  testWidgets(
      'SplashScreen displays TooloraAppIcon and transitions to HomeShell with Regions tab',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp(showSplash: true));

    expect(find.byType(TooloraAppIcon), findsOneWidget);
    expect(find.text('Toolora'), findsOneWidget);
    expect(find.text('Traditional Craft & Cultural Heritage'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    // HomeShell AppBar includes TooloraAppIcon
    expect(find.byType(TooloraAppIcon), findsOneWidget);

    // Navigate to Regions tab
    await tester.tap(find.text('Regions'));
    await tester.pumpAndSettle();

    expect(find.text('Cultural Regions'), findsOneWidget);
    expect(find.text('All Heritage Origins'), findsOneWidget);
  });
}
