import 'package:flutter_test/flutter_test.dart';

import 'package:toolora/app.dart';
import 'package:toolora/models/craft_category.dart';
import 'package:toolora/state/saved_collections_controller.dart';

void main() {
  test('SavedCollectionsController serializes and restores offline state', () {
    final original = SavedCollectionsController();
    original.toggleBookmark('kanna-plane');
    final custom = original.createFolder('Offline Joinery')!;
    original.toggleToolInFolder(custom.id, 'kanna-plane');
    original.recordViewed('kanna-plane');
    original.recordArticleRead('pull-plane-joinery');
    original.recordQuizScore(5);
    original.toggleInterest(CraftCategory.woodworking);

    final snapshot = original.toJson();

    final restored = SavedCollectionsController();
    restored.loadFromJson(snapshot);

    expect(restored.isBookmarked('kanna-plane'), isTrue);
    expect(restored.toolsInFolder(custom.id).length, 1);
    expect(restored.recentlyViewedTools.first.id, 'kanna-plane');
    expect(restored.completedArticlesCount, 1);
    expect(restored.bestQuizScore, 5);
    expect(restored.hasInterest(CraftCategory.woodworking), isTrue);
  });

  testWidgets('SavedScreen displays Offline Access Ready banner',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TooloraApp());

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Offline Access Ready'), findsOneWidget);
    expect(
      find.textContaining('cached locally for offline exploration'),
      findsOneWidget,
    );
  });
}
