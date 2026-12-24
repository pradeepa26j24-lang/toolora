import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets(
      'Discover section renders featured tools and recommended learning materials',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Featured Traditional Tools'), findsOneWidget);
    expect(find.text('Recommended Learning Materials'), findsOneWidget);
    expect(
      find.text('Why Pulling Planes Create Mirror-Smooth Timber'),
      findsOneWidget,
    );

    await tester.tap(
      find.text('Why Pulling Planes Create Mirror-Smooth Timber'),
    );
    await tester.pumpAndSettle();

    expect(find.text('How It Is Made'), findsOneWidget);
    expect(find.text('How It Is Used'), findsOneWidget);
    expect(find.text('Key Takeaways'), findsOneWidget);
    expect(find.text('Featured Tools in This Guide'), findsOneWidget);
  });
}
