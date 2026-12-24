import 'craft_category.dart';

/// A multiple-choice cultural heritage question about traditional tools.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.category,
    required this.relatedToolId,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final CraftCategory category;
  final String relatedToolId;
}
