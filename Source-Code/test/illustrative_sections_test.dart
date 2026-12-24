import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';
import 'package:toolora/widgets/tool_illustration.dart';

void main() {
  testWidgets(
      'ExploreScreen renders Featured Traditional Tools and Recommended sections with illustrations',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    expect(find.text('Featured Traditional Tools'), findsOneWidget);
    expect(find.text('Recommended for You'), findsOneWidget);
    expect(find.byType(ToolIllustration), findsWidgets);
  });
}
