import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';

void main() {
  testWidgets('Toolora app renders home screen', (tester) async {
    await tester.pumpWidget(const TooloraApp());
    expect(find.text('Toolora'), findsOneWidget);
    expect(find.text('Welcome to Toolora'), findsOneWidget);
  });
}
