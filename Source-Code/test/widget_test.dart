import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets('Toolora splash screen transitions to home screen', (tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Toolora'), findsOneWidget);
    expect(find.text('Discover Traditional Tools'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Toolora'), findsOneWidget);
  });
}
