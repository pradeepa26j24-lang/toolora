import 'package:flutter/material.dart';

import '../data/seed_learning_materials.dart';
import '../data/seed_timelines.dart';
import '../data/seed_tools.dart';
import '../data/seed_usage_guides.dart';
import '../models/learning_material.dart';
import '../models/tool_item.dart';
import '../state/saved_collections_controller.dart';
import '../widgets/folder_picker_sheet.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/pronunciation_button.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/tool_illustration.dart';
import 'compare_screen.dart';
import 'learning_material_detail_screen.dart';
import 'timeline_screen.dart';
import 'usage_guide_screen.dart';

/// Detailed heritage page displaying a tool's history, materials, uses,
/// cultural significance, and region of origin.
class ToolDetailScreen extends StatefulWidget {
  const ToolDetailScreen({
    super.key,
    required this.tool,
  });

  final ToolItem tool;

  @override
  State<ToolDetailScreen> createState() => _ToolDetailScreenState();
}

class _ToolDetailScreenState extends State<ToolDetailScreen> {
  bool _recordedView = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_recordedView) {
      _recordedView = true;
      final controller = SavedCollectionsScope.maybeOf(context);
      final toolId = widget.tool.id;
      if (controller != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.recordViewed(toolId);
        });
      }
    }
  }

  List<ToolItem> get _relatedTools => kSeedTools
      .where(
        (candidate) =>
            candidate.category == widget.tool.category &&
            candidate.id != widget.tool.id,
      )
      .toList();

  List<LearningMaterial> get _relatedArticles => kSeedLearningMaterials
      .where((article) => article.relatedToolIds.contains(widget.tool.id))
      .toList();

  @override
  Widget build(BuildContext context) {
    final tool = widget.tool;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = tool.category.accentColor;
    final related = _relatedTools;
    final relatedArticles = _relatedArticles;
    final savedController = SavedCollectionsScope.maybeOf(context);
    final isBookmarked = savedController?.isBookmarked(tool.id) ?? false;

    return Scaffold(
      appBar: AppBar(
        title: Text(tool.category.label),
        actions: [
          if (savedController != null) ...[
            IconButton(
              tooltip: savedController.isInCompare(tool.id)
                  ? 'Remove from compare'
                  : 'Add to compare',
              onPressed: () {
                savedController.toggleCompare(tool.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      savedController.isInCompare(tool.id)
                          ? 'Added "${tool.name}" to Compare'
                          : 'Removed "${tool.name}" from Compare',
                    ),
                    action: SnackBarAction(
                      label: 'Compare',
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const CompareScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
              icon: Icon(
                savedController.isInCompare(tool.id)
                    ? Icons.compare_arrows_rounded
                    : Icons.compare_outlined,
              ),
            ),
            IconButton(
              tooltip: 'Organize in folders',
              onPressed: () => showFolderPickerSheet(context, tool),
              icon: const Icon(Icons.create_new_folder_outlined),
            ),
            IconButton(
              tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark tool',
              onPressed: () => savedController.toggleBookmark(tool.id),
              icon: Icon(
                isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
              ),
            ),
          ],
        ],
      ),
      body: ResponsiveContentFrame(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
          _ToolHeroHeader(tool: tool, accent: accent),
          if (tool.phoneticGuide.isNotEmpty) ...[
            const SizedBox(height: 12),
            PronunciationButton(
              term: tool.localName,
              phoneticGuide: tool.phoneticGuide,
              languageOrigin: tool.languageOrigin.isNotEmpty
                  ? tool.languageOrigin
                  : tool.region,
            ),
          ],
          const SizedBox(height: 16),
          _OriginAndEraCard(tool: tool),
          if (kSeedTimelines.any((t) => t.toolId == tool.id)) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TimelineScreen(initialToolId: tool.id),
                    ),
                  );
                },
                icon: const Icon(Icons.timeline_rounded),
                label: const Text('Trace Historical Timeline'),
              ),
            ),
          ],
          if (kSeedUsageGuides.any((g) => g.toolId == tool.id)) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => UsageGuideScreen(initialToolId: tool.id),
                    ),
                  );
                },
                icon: const Icon(Icons.health_and_safety_outlined),
                label: const Text('Step-by-Step Safe Use Guide'),
              ),
            ),
          ],
          const SizedBox(height: 16),
          _SectionCard(
            icon: Icons.history_edu_rounded,
            title: 'History & Lineage',
            accent: scheme.primary,
            child: Text(
              tool.history,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            icon: Icons.layers_outlined,
            title: 'Materials & Craftsmanship',
            accent: scheme.secondary,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tool.materials
                  .map(
                    (material) => Chip(
                      avatar: Icon(
                        Icons.circle,
                        size: 8,
                        color: scheme.secondary,
                      ),
                      label: Text(material),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            icon: Icons.build_circle_outlined,
            title: 'Traditional Uses',
            accent: accent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Primary Purpose: ${tool.purpose}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ...tool.uses.map(
                  (use) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Icon(
                            Icons.arrow_right_rounded,
                            size: 18,
                            color: accent,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            use,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            icon: Icons.auto_awesome_rounded,
            title: 'Cultural Significance',
            accent: scheme.tertiary,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.tertiaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: scheme.tertiary.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                tool.culturalSignificance,
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.55,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            icon: Icons.diversity_3_rounded,
            title: 'Cultural Story & Community Traditions',
            accent: scheme.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tool.heritageStory,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: scheme.primary.withValues(alpha: 0.22),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.groups_outlined,
                        size: 19,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Community Traditions',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              tool.communityTradition,
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (relatedArticles.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'How It Is Made & Used',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            ...relatedArticles.map(
              (article) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: accent.withValues(alpha: 0.14),
                      child: Icon(article.type.icon, color: accent, size: 20),
                    ),
                    title: Text(
                      article.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${article.type.label} · ${article.durationLabel}',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              LearningMaterialDetailScreen(material: article),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
          if (related.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'More in ${tool.category.label}',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            ...related.map(
              (other) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: accent.withValues(alpha: 0.14),
                      child: Icon(other.category.icon, color: accent, size: 20),
                    ),
                    title: Text(
                      other.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${other.region} · ${other.purpose}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => ToolDetailScreen(tool: other),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    ),
    );
  }
}

class _ToolHeroHeader extends StatelessWidget {
  const _ToolHeroHeader({
    required this.tool,
    required this.accent,
  });

  final ToolItem tool;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ToolIllustration(
            category: tool.category,
            height: 132,
            borderRadius: 14,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeritageBadge(
                      label: tool.category.label,
                      icon: tool.category.icon,
                      color: accent,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tool.localName,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            tool.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tool.summary,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.45,
              color: scheme.onSurface.withValues(alpha: 0.88),
            ),
          ),
        ],
      ),
    );
  }
}

class _OriginAndEraCard extends StatelessWidget {
  const _OriginAndEraCard({required this.tool});

  final ToolItem tool;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: _MetadataTile(
                icon: Icons.public_rounded,
                label: 'Region of Origin',
                value: tool.region,
                color: scheme.secondary,
              ),
            ),
            Container(
              width: 1,
              height: 40,
              color: scheme.outline,
              margin: const EdgeInsets.symmetric(horizontal: 12),
            ),
            Expanded(
              child: _MetadataTile(
                icon: Icons.schedule_rounded,
                label: 'Historical Era',
                value: tool.era,
                color: scheme.tertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetadataTile extends StatelessWidget {
  const _MetadataTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.accent,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 19, color: accent),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
