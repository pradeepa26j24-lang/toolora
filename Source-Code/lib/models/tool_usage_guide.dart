import 'craft_category.dart';

/// A single step in using a traditional tool safely and correctly.
class UsageGuideStep {
  const UsageGuideStep({
    required this.title,
    required this.instruction,
    required this.safetyTip,
    required this.commonMistake,
  });

  final String title;
  final String instruction;
  final String safetyTip;
  final String commonMistake;
}

/// Complete step-by-step safety and technique guide for a traditional tool.
class ToolUsageGuide {
  const ToolUsageGuide({
    required this.toolId,
    required this.toolName,
    required this.category,
    required this.safetyChecklist,
    required this.steps,
    required this.aftercareNote,
  });

  final String toolId;
  final String toolName;
  final CraftCategory category;
  final List<String> safetyChecklist;
  final List<UsageGuideStep> steps;
  final String aftercareNote;
}
