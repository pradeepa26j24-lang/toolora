import 'craft_category.dart';

/// A single historical stage in the evolution of a traditional tool.
class ToolTimelineMilestone {
  const ToolTimelineMilestone({
    required this.eraLabel,
    required this.title,
    required this.region,
    required this.innovation,
    required this.materialsShift,
  });

  final String eraLabel;
  final String title;
  final String region;
  final String innovation;
  final String materialsShift;
}

/// Chronological development record for a selected traditional tool.
class ToolEvolutionTimeline {
  const ToolEvolutionTimeline({
    required this.toolId,
    required this.toolName,
    required this.category,
    required this.spanLabel,
    required this.milestones,
  });

  final String toolId;
  final String toolName;
  final CraftCategory category;
  final String spanLabel;
  final List<ToolTimelineMilestone> milestones;
}
