import 'package:flutter/material.dart';

import '../data/seed_tools.dart';
import '../models/craft_category.dart';
import '../models/tool_item.dart';
import '../widgets/category_grid_card.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/tool_card.dart';
import 'tool_detail_screen.dart';

/// Home screen for Toolora featuring traditional craft categories and curated tools.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    this.onOpenCatalog,
  });

  final VoidCallback? onOpenCatalog;

  void _openToolDetail(BuildContext context, ToolItem tool) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ToolDetailScreen(tool: tool),
      ),
    );
  }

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

  ToolItem get _featuredTool {
    return kSeedTools.firstWhere(
      (tool) => tool.isFeatured,
      orElse: () => kSeedTools.first,
    );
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final featured = _featuredTool;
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
        _HeritageSpotlightBanner(
          tool: featured,
          onExploreTap: () => _openToolDetail(context, featured),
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
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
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

class _HeritageSpotlightBanner extends StatelessWidget {
  const _HeritageSpotlightBanner({
    required this.tool,
    required this.onExploreTap,
  });

  final ToolItem tool;
  final VoidCallback onExploreTap;

  void _openToolDetail(BuildContext context, ToolItem tool) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ToolDetailScreen(tool: tool),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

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
                label: 'Heritage Spotlight',
                icon: Icons.auto_awesome_rounded,
                color: scheme.primary,
              ),
              const Spacer(),
              Text(
                tool.era,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onPrimaryContainer.withValues(alpha: 0.78),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            tool.name,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${tool.localName} · ${tool.region}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            tool.summary,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onPrimaryContainer.withValues(alpha: 0.9),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: onExploreTap,
            icon: const Icon(Icons.menu_book_rounded, size: 18),
            label: const Text('Read Craft Story'),
          ),
        ],
      ),
    );
  }
}
