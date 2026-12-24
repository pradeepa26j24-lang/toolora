import 'package:flutter/material.dart';

import '../data/seed_learning_materials.dart';
import '../data/seed_tools.dart';
import '../models/craft_category.dart';
import '../models/learning_material.dart';
import '../models/tool_item.dart';
import '../state/saved_collections_controller.dart';
import '../widgets/category_grid_card.dart';
import '../widgets/daily_learning_card.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/recently_viewed_section.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/tool_card.dart';
import '../widgets/tool_illustration.dart';
import '../widgets/tool_of_the_day_card.dart';
import 'compare_screen.dart';
import 'cultural_stories_screen.dart';
import 'glossary_screen.dart';
import 'learning_material_detail_screen.dart';
import 'quiz_screen.dart';
import 'timeline_screen.dart';
import 'tool_detail_screen.dart';
import 'usage_guide_screen.dart';

/// Home screen for Toolora featuring traditional craft categories and curated tools.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    this.onOpenCatalog,
  });

  final VoidCallback? onOpenCatalog;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  CraftCategory? _selectedCategory;

  List<ToolItem> get _filteredTools {
    if (_selectedCategory == null) {
      return kSeedTools;
    }
    return kSeedTools
        .where((tool) => tool.category == _selectedCategory)
        .toList();
  }

  List<ToolItem> get _featuredTools {
    final featured = kSeedTools.where((tool) => tool.isFeatured).toList();
    return featured.isNotEmpty ? featured : [kSeedTools.first];
  }

  List<ToolItem> _recommendedTools(Set<CraftCategory> interests) {
    if (interests.isNotEmpty) {
      final matched = kSeedTools
          .where((tool) => interests.contains(tool.category))
          .toList();
      if (matched.isNotEmpty) {
        return matched;
      }
    }
    final recommended = kSeedTools.where((tool) => tool.isRecommended).toList();
    return recommended.isNotEmpty ? recommended : kSeedTools.take(4).toList();
  }

  int _countForCategory(CraftCategory category) {
    return kSeedTools.where((tool) => tool.category == category).length;
  }

  void _toggleCategory(CraftCategory category) {
    setState(() {
      _selectedCategory = _selectedCategory == category ? null : category;
    });
  }

  void _openToolDetail(BuildContext context, ToolItem tool) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ToolDetailScreen(tool: tool),
      ),
    );
  }

  void _openLearningMaterial(BuildContext context, LearningMaterial material) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LearningMaterialDetailScreen(material: material),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final featuredTools = _featuredTools;
    final interests =
        SavedCollectionsScope.maybeOf(context)?.selectedInterests ??
            const <CraftCategory>{};
    final recommendedTools = _recommendedTools(interests);
    final tools = _filteredTools;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        if (widget.onOpenCatalog != null) ...[
          InkWell(
            onTap: widget.onOpenCatalog,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: theme.cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: scheme.outline),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Search by name, category, origin, or purpose...',
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: scheme.primary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],
        const ToolOfTheDayCard(),
        const SizedBox(height: 16),
        const DailyLearningCardWidget(),
        const SizedBox(height: 16),
        const RecentlyViewedSection(),
        const SizedBox(height: 18),
        Row(
          children: [
            Icon(Icons.auto_awesome_mosaic_rounded,
                size: 20, color: scheme.primary),
            const SizedBox(width: 8),
            Text(
              'Discover',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          'Featured traditional tools & recommended learning materials',
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: scheme.secondaryContainer,
              child: Icon(
                Icons.timeline_rounded,
                color: scheme.onSecondaryContainer,
              ),
            ),
            title: const Text(
              'Interactive Historical Timeline',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Trace how iconic traditional tools evolved across eras',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TimelineScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: scheme.primaryContainer,
              child: Icon(
                Icons.health_and_safety_outlined,
                color: scheme.onPrimaryContainer,
              ),
            ),
            title: const Text(
              'Safe & Correct Use Guides',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Step-by-step technique, safety checklists & aftercare',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const UsageGuideScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: scheme.tertiaryContainer,
              child: Icon(
                Icons.record_voice_over_outlined,
                color: scheme.onTertiaryContainer,
              ),
            ),
            title: const Text(
              'Pronunciation & Regional Terms',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Hear traditional tool names and regional craft terminology',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const GlossaryScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: scheme.primaryContainer,
              child: Icon(
                Icons.quiz_outlined,
                color: scheme.onPrimaryContainer,
              ),
            ),
            title: const Text(
              'Traditional Tools Heritage Quiz',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Test your knowledge of traditional crafts & cultural heritage',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const QuizScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: scheme.secondaryContainer,
              child: Icon(
                Icons.compare_arrows_rounded,
                color: scheme.onSecondaryContainer,
              ),
            ),
            title: const Text(
              'Compare Traditional Tools',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text(
              'Compare origin, era, materials, and uses side by side',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CompareScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Featured Traditional Tools',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Illustrative highlights from the heritage archive',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 274,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: featuredTools.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final tool = featuredTools[index];
              return _FeaturedExampleCard(
                tool: tool,
                onTap: () => _openToolDetail(context, tool),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Recommended Learning Materials',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Short educational articles on how tools are made and used',
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 186,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kSeedLearningMaterials.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final material = kSeedLearningMaterials[index];
              return _LearningMaterialCard(
                material: material,
                onTap: () => _openLearningMaterial(context, material),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recommended for You',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  interests.isEmpty
                      ? 'Handpicked regional crafts to explore next'
                      : 'Tailored to your selected craft interests',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 214,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: recommendedTools.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final tool = recommendedTools[index];
              return _RecommendedToolCard(
                tool: tool,
                onTap: () => _openToolDetail(context, tool),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cultural Stories & Community Traditions',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Heritage narratives and living community customs behind each tool',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CulturalStoriesScreen(),
                  ),
                );
              },
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: featuredTools.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final tool = featuredTools[index];
              return _CulturalStoryCard(
                tool: tool,
                onTap: () => _openToolDetail(context, tool),
              );
            },
          ),
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Craft Categories',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Explore tools shaped by generations of artisans',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (_selectedCategory != null)
              TextButton.icon(
                onPressed: () => setState(() => _selectedCategory = null),
                icon: const Icon(Icons.close_rounded, size: 16),
                label: const Text('All'),
              ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: CraftCategory.values.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: ResponsiveLayout.categoryGridColumns(
              MediaQuery.sizeOf(context).width,
            ),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.32,
          ),
          itemBuilder: (context, index) {
            final category = CraftCategory.values[index];
            return CategoryGridCard(
              category: category,
              toolCount: _countForCategory(category),
              isSelected: _selectedCategory == category,
              onTap: () => _toggleCategory(category),
            );
          },
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectedCategory == null
                  ? 'Curated Traditional Tools'
                  : '${_selectedCategory!.label} Tools',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${tools.length} items',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...tools.map(
          (tool) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ToolCard(
              tool: tool,
              onTap: () => _openToolDetail(context, tool),
            ),
          ),
        ),
      ],
    );
  }
}

class _FeaturedExampleCard extends StatelessWidget {
  const _FeaturedExampleCard({
    required this.tool,
    required this.onTap,
  });

  final ToolItem tool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = tool.category.accentColor;

    return SizedBox(
      width: 268,
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ToolIllustration(
                  category: tool.category,
                  height: 112,
                  borderRadius: 12,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    HeritageBadge(
                      label: tool.category.label,
                      color: accent,
                    ),
                    const Spacer(),
                    Text(
                      tool.era.split('–').first.trim(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  tool.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tool.region,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  tool.summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RecommendedToolCard extends StatelessWidget {
  const _RecommendedToolCard({
    required this.tool,
    required this.onTap,
  });

  final ToolItem tool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = tool.category.accentColor;

    return SizedBox(
      width: 224,
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ToolIllustration(
                  category: tool.category,
                  height: 82,
                  borderRadius: 12,
                ),
                const SizedBox(height: 10),
                HeritageBadge(
                  label: 'Recommended',
                  icon: Icons.thumb_up_alt_outlined,
                  color: scheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  tool.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tool.purpose,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tool.region,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LearningMaterialCard extends StatelessWidget {
  const _LearningMaterialCard({
    required this.material,
    required this.onTap,
  });

  final LearningMaterial material;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = material.category.accentColor;

    return SizedBox(
      width: 264,
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    HeritageBadge(
                      label: material.type.label,
                      icon: material.type.icon,
                      color: accent,
                    ),
                    const Spacer(),
                    Text(
                      material.durationLabel,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  material.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: Text(
                    material.summary,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      material.category.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: scheme.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CulturalStoryCard extends StatelessWidget {
  const _CulturalStoryCard({
    required this.tool,
    required this.onTap,
  });

  final ToolItem tool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = tool.category.accentColor;

    return SizedBox(
      width: 280,
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    HeritageBadge(
                      label: tool.region,
                      icon: Icons.groups_outlined,
                      color: accent,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  tool.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: Text(
                    tool.communityTradition,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      'Read heritage story',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: scheme.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
