/// A daily bite-sized heritage card highlighting one traditional tool.
class DailyLearningCard {
  const DailyLearningCard({
    required this.id,
    required this.toolId,
    required this.interestingFact,
    required this.shortDescription,
  });

  final String id;
  final String toolId;
  final String interestingFact;
  final String shortDescription;
}
