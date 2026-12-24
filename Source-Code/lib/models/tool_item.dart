import 'craft_category.dart';

/// Represents a traditional or heritage tool in the Toolora archive.
class ToolItem {
  const ToolItem({
    required this.id,
    required this.name,
    required this.localName,
    required this.category,
    required this.region,
    required this.era,
    required this.purpose,
    required this.history,
    required this.uses,
    required this.materials,
    required this.summary,
    required this.culturalSignificance,
    required this.heritageStory,
    required this.communityTradition,
    this.phoneticGuide = '',
    this.languageOrigin = '',
    this.isFeatured = false,
    this.isRecommended = false,
  });

  final String id;
  final String name;
  final String localName;
  final CraftCategory category;
  final String region;
  final String era;
  final String purpose;
  final String history;
  final List<String> uses;
  final List<String> materials;
  final String summary;
  final String culturalSignificance;
  final String heritageStory;
  final String communityTradition;
  final String phoneticGuide;
  final String languageOrigin;
  final bool isFeatured;
  final bool isRecommended;

  /// Returns true if [query] matches the tool's name, category, origin, or purpose.
  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return true;
    }

    return name.toLowerCase().contains(normalized) ||
        localName.toLowerCase().contains(normalized) ||
        category.label.toLowerCase().contains(normalized) ||
        region.toLowerCase().contains(normalized) ||
        era.toLowerCase().contains(normalized) ||
        purpose.toLowerCase().contains(normalized) ||
        summary.toLowerCase().contains(normalized) ||
        materials.any((m) => m.toLowerCase().contains(normalized)) ||
        uses.any((u) => u.toLowerCase().contains(normalized));
  }
}
