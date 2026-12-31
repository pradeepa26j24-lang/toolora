import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:toolora/app.dart';
import 'package:toolora/screens/login_screen.dart';

void main() {
  testWidgets('Toolora splash screen transitions to login screen', (tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Toolora'), findsOneWidget);
    expect(find.text('Discover Traditional Tools'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('LoginScreen toggles password visibility and logs in', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginScreen()),
    );

    final toggleButton = find.byKey(const Key('toggle_password_visibility'));
    expect(toggleButton, findsOneWidget);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(toggleButton);
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('login_email_field')),
      'user@toolora.app',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'secret123',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pumpAndSettle();

    expect(find.text('Tool Categories'), findsOneWidget);
  });
}
