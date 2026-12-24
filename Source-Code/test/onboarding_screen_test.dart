import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Onboarding introduces Toolora, lets users select craft interests, and tailors recommendations',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp(showOnboarding: true));

    // Slide 1
    expect(find.text('Welcome to Toolora'), findsOneWidget);
    expect(find.text('Explore Traditional Tools & Living Craft'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Slide 2
    expect(find.text('Learn & Compare'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Slide 3: Select Interests
    expect(find.text('Select Your Craft Interests'), findsOneWidget);
    await tester.tap(find.textContaining('Weaving'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Start Exploring'));
    await tester.pumpAndSettle();

    // Landed on HomeShell / ExploreScreen with tailored subtitle
    expect(find.text('Tool of the Day'), findsOneWidget);
    expect(find.text('Tailored to your selected craft interests'), findsOneWidget);
  });
}
