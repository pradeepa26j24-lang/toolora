import 'package:flutter/material.dart';

import '../data/seed_learning_materials.dart';
import '../data/seed_timelines.dart';
import '../data/seed_tools.dart';
import '../data/seed_usage_guides.dart';
import '../models/learning_material.dart';
import '../models/tool_item.dart';
import '../screens/learning_material_detail_screen.dart';
import '../screens/timeline_screen.dart';
import '../screens/tool_detail_screen.dart';
import '../screens/usage_guide_screen.dart';
import 'heritage_badge.dart';
import 'tool_illustration.dart';

/// Returns the deterministic Tool of the Day for [date].
ToolItem toolOfTheDayForDate(DateTime date) {
  final dayIndex = DateTime(date.year, date.month, date.day)
      .difference(DateTime(2026, 1, 1))
      .inDays;
  return kSeedTools[dayIndex.abs() % kSeedTools.length];
}

/// Highlighted "Tool of the Day" card with recommended related content.
class ToolOfTheDayCard extends StatelessWidget {
  const ToolOfTheDayCard({
    super.key,
    this.date,
  });

  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tool = toolOfTheDayForDate(date ?? DateTime.now());
    final accent = tool.category.accentColor;

    final LearningMaterial? relatedArticle = kSeedLearningMaterials
        .where((m) => m.relatedToolIds.contains(tool.id))
        .firstOrNull;
    final bool hasTimeline = kSeedTimelines.any((t) => t.toolId == tool.id);
    final bool hasGuide = kSeedUsageGuides.any((g) => g.toolId == tool.id);
    final ToolItem? siblingTool = kSeedTools
        .where((t) => t.category == tool.category && t.id != tool.id)
        .firstOrNull;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primaryContainer,
            scheme.tertiaryContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              HeritageBadge(
                label: 'Tool of the Day',
                icon: Icons.auto_awesome_rounded,
                color: scheme.primary,
              ),
              const Spacer(),
              Text(
                tool.era,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ToolIllustration(
            category: tool.category,
            height: 108,
            borderRadius: 14,
          ),
          const SizedBox(height: 12),
          Text(
            tool.name,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${tool.localName} · ${tool.region}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onPrimaryContainer.withValues(alpha: 0.82),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tool.summary,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onPrimaryContainer.withValues(alpha: 0.92),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ToolDetailScreen(tool: tool),
                ),
              );
            },
            icon: const Icon(Icons.menu_book_rounded, size: 18),
            label: const Text('Read Craft Story'),
          ),
          const SizedBox(height: 14),
          Divider(
            color: scheme.onPrimaryContainer.withValues(alpha: 0.16),
            height: 1,
          ),
          const SizedBox(height: 12),
          Text(
            'Recommended Related Content',
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (relatedArticle != null)
                ActionChip(
                  avatar: Icon(
                    relatedArticle.type.icon,
                    size: 16,
                    color: accent,
                  ),
                  label: Text('Article: ${relatedArticle.title}'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => LearningMaterialDetailScreen(
                          material: relatedArticle,
                        ),
                      ),
                    );
                  },
                ),
              if (hasGuide)
                ActionChip(
                  avatar: Icon(
                    Icons.health_and_safety_outlined,
                    size: 16,
                    color: scheme.primary,
                  ),
                  label: const Text('Safe Use Guide'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            UsageGuideScreen(initialToolId: tool.id),
                      ),
                    );
                  },
                ),
              if (hasTimeline)
                ActionChip(
                  avatar: Icon(
                    Icons.timeline_rounded,
                    size: 16,
                    color: scheme.secondary,
                  ),
                  label: const Text('Historical Timeline'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TimelineScreen(initialToolId: tool.id),
                      ),
                    );
                  },
                ),
              if (siblingTool != null)
                ActionChip(
                  avatar: Icon(
                    siblingTool.category.icon,
                    size: 16,
                    color: accent,
                  ),
                  label: Text('Related: ${siblingTool.name}'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ToolDetailScreen(tool: siblingTool),
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}
