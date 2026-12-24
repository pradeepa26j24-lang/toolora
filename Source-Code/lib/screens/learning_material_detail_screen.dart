import 'package:flutter/material.dart';

import '../data/seed_tools.dart';
import '../models/learning_material.dart';
import '../models/tool_item.dart';
import '../state/saved_collections_controller.dart';
import '../widgets/heritage_badge.dart';
import 'tool_detail_screen.dart';

/// Reading view for a curated heritage learning guide.
class LearningMaterialDetailScreen extends StatefulWidget {
  const LearningMaterialDetailScreen({
    super.key,
    required this.material,
  });

  final LearningMaterial material;

  @override
  State<LearningMaterialDetailScreen> createState() =>
      _LearningMaterialDetailScreenState();
}

class _LearningMaterialDetailScreenState
    extends State<LearningMaterialDetailScreen> {
  bool _recordedRead = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_recordedRead) {
      _recordedRead = true;
      final controller = SavedCollectionsScope.maybeOf(context);
      final articleId = widget.material.id;
      if (controller != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.recordArticleRead(articleId);
        });
      }
    }
  }

  List<ToolItem> get _relatedTools => kSeedTools
      .where((tool) => widget.material.relatedToolIds.contains(tool.id))
      .toList();

  @override
  Widget build(BuildContext context) {
    final material = widget.material;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = material.category.accentColor;
    final related = _relatedTools;

    return Scaffold(
      appBar: AppBar(
        title: Text(material.type.label),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: accent.withValues(alpha: 0.28)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    HeritageBadge(
                      label: material.type.label,
                      icon: material.type.icon,
                      color: accent,
                    ),
                    HeritageBadge(
                      label: material.category.label,
                      icon: material.category.icon,
                      color: scheme.secondary,
                    ),
                    HeritageBadge(
                      label: material.durationLabel,
                      icon: Icons.schedule_rounded,
                      color: scheme.tertiary,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  material.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  material.summary,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                    color: scheme.onSurface.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _ArticleSectionCard(
            icon: Icons.handyman_outlined,
            title: 'How It Is Made',
            accent: accent,
            body: material.howItIsMade,
          ),
          const SizedBox(height: 14),
          _ArticleSectionCard(
            icon: Icons.build_circle_outlined,
            title: 'How It Is Used',
            accent: scheme.secondary,
            body: material.howItIsUsed,
          ),
          if (material.craftsmanNote != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.tertiaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: scheme.tertiary.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.format_quote_rounded,
                    color: scheme.tertiary,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      material.craftsmanNote!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline_rounded,
                          size: 20, color: accent),
                      const SizedBox(width: 8),
                      Text(
                        'Key Takeaways',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...material.keyTakeaways.asMap().entries.map(
                        (entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 11,
                                backgroundColor: accent.withValues(alpha: 0.16),
                                child: Text(
                                  '${entry.key + 1}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  entry.value,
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
          ),
          if (related.isNotEmpty) ...[
            const SizedBox(height: 22),
            Text(
              'Featured Tools in This Guide',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            ...related.map(
              (tool) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          tool.category.accentColor.withValues(alpha: 0.14),
                      child: Icon(
                        tool.category.icon,
                        color: tool.category.accentColor,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      tool.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${tool.region} · ${tool.purpose}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ToolDetailScreen(tool: tool),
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
    );
  }
}

class _ArticleSectionCard extends StatelessWidget {
  const _ArticleSectionCard({
    required this.icon,
    required this.title,
    required this.accent,
    required this.body,
  });

  final IconData icon;
  final String title;
  final Color accent;
  final String body;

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
                Icon(icon, size: 20, color: accent),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
            ),
          ],
        ),
      ),
    );
  }
}
