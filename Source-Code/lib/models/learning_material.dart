import 'package:flutter/material.dart';

import 'craft_category.dart';

/// Format/type of an offline heritage learning resource.
enum LearningMaterialType {
  fieldGuide(
    label: 'Field Guide',
    icon: Icons.menu_book_rounded,
  ),
  workshopNote(
    label: 'Workshop Note',
    icon: Icons.architecture_rounded,
  ),
  historicalEssay(
    label: 'Heritage Essay',
    icon: Icons.history_edu_rounded,
  ),
  preservationGuide(
    label: 'Care & Preservation',
    icon: Icons.verified_user_outlined,
  );

  const LearningMaterialType({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

/// Curated offline learning resource paired with traditional tools.
class LearningMaterial {
  const LearningMaterial({
    required this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.durationLabel,
    required this.summary,
    required this.howItIsMade,
    required this.howItIsUsed,
    required this.keyTakeaways,
    required this.relatedToolIds,
    this.craftsmanNote,
  });

  final String id;
  final String title;
  final LearningMaterialType type;
  final CraftCategory category;
  final String durationLabel;
  final String summary;
  final String howItIsMade;
  final String howItIsUsed;
  final List<String> keyTakeaways;
  final List<String> relatedToolIds;
  final String? craftsmanNote;
}
