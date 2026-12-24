import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';
import 'package:toolora/data/seed_quiz_questions.dart';

void main() {
  testWidgets(
      'Heritage Quiz lets users answer questions, view insights, and finish',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Traditional Tools Heritage Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Heritage Quiz'), findsOneWidget);
    expect(find.text('Question 1 of ${kSeedQuizQuestions.length}'), findsOneWidget);

    for (var i = 0; i < kSeedQuizQuestions.length; i++) {
      final q = kSeedQuizQuestions[i];
      await tester.tap(find.text(q.options[q.correctIndex]));
      await tester.pumpAndSettle();

      expect(find.text('Cultural Insight'), findsOneWidget);

      if (i < kSeedQuizQuestions.length - 1) {
        await tester.tap(find.text('Next Question'));
      } else {
        await tester.tap(find.text('See Results'));
      }
      await tester.pumpAndSettle();
    }

    expect(find.text('Master Heritage Artisan'), findsOneWidget);
    expect(
      find.text(
        'You scored ${kSeedQuizQuestions.length} out of ${kSeedQuizQuestions.length}',
      ),
      findsOneWidget,
    );
  });
}
