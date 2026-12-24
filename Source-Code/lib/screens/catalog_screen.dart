import 'package:flutter/material.dart';

import '../data/seed_tools.dart';
import '../models/craft_category.dart';
import '../models/tool_item.dart';
import '../widgets/tool_card.dart';
import 'tool_detail_screen.dart';

enum _CatalogSort { name, category, origin }

/// Searchable and filterable directory of traditional tools.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  CraftCategory? _selectedCategory;
  String? _selectedOrigin;
  _CatalogSort _sort = _CatalogSort.name;

  late final List<String> _origins =
      (kSeedTools.map((t) => t.region).toSet().toList()..sort());

  final List<String> _quickQueries = const [
    'Kanna',
    'Weaving',
    'Japan',
    'Grinding',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ToolItem> get _filteredTools {
    final results = kSeedTools.where((tool) {
      if (_selectedCategory != null && tool.category != _selectedCategory) {
        return false;
      }
      if (_selectedOrigin != null && tool.region != _selectedOrigin) {
        return false;
      }
      return tool.matchesQuery(_query);
    }).toList();

    results.sort((a, b) {
      return switch (_sort) {
        _CatalogSort.name => a.name.compareTo(b.name),
        _CatalogSort.category => a.category.label.compareTo(b.category.label),
        _CatalogSort.origin => a.region.compareTo(b.region),
      };
    });

    return results;
  }

  bool get _hasActiveFilters =>
      _query.trim().isNotEmpty ||
      _selectedCategory != null ||
      _selectedOrigin != null;

  void _clearAllFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedCategory = null;
      _selectedOrigin = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tools = _filteredTools;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search by name, category, origin, or purpose...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
              filled: true,
              fillColor: theme.cardTheme.color,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: scheme.outline),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: scheme.outline),
              ),
            ),
          ),
        ),
        if (_query.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Row(
              children: [
                Text(
                  'Try:',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _quickQueries
                          .map(
                            (sample) => Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ActionChip(
                                label: Text(sample),
                                visualDensity: VisualDensity.compact,
                                onPressed: () {
                                  _searchController.text = sample;
                                  setState(() => _query = sample);
                                },
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
              ),
              ...CraftCategory.values.map(
                (category) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      category.icon,
                      size: 16,
                      color: _selectedCategory == category
                          ? scheme.onSecondaryContainer
                          : category.accentColor,
                    ),
                    label: Text(category.label),
                    selected: _selectedCategory == category,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = selected ? category : null;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String?>(
                  initialValue: _selectedOrigin,
                  isExpanded: true,
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    prefixIcon: const Icon(Icons.public_rounded, size: 18),
                    filled: true,
                    fillColor: theme.cardTheme.color,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: scheme.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: scheme.outline),
                    ),
                  ),
                  hint: const Text('All Origins'),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All Origins'),
                    ),
                    ..._origins.map(
                      (origin) => DropdownMenuItem<String?>(
                        value: origin,
                        child: Text(
                          origin,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                  onChanged: (value) => setState(() => _selectedOrigin = value),
                ),
              ),
              const SizedBox(width: 8),
              PopupMenuButton<_CatalogSort>(
                tooltip: 'Sort tools',
                initialValue: _sort,
                onSelected: (value) => setState(() => _sort = value),
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: _CatalogSort.name,
                    child: Text('Sort: Name (A–Z)'),
                  ),
                  PopupMenuItem(
                    value: _CatalogSort.category,
                    child: Text('Sort: Category'),
                  ),
                  PopupMenuItem(
                    value: _CatalogSort.origin,
                    child: Text('Sort: Origin'),
                  ),
                ],
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: scheme.outline),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.sort_rounded, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        switch (_sort) {
                          _CatalogSort.name => 'Name',
                          _CatalogSort.category => 'Category',
                          _CatalogSort.origin => 'Origin',
                        },
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${tools.length} ${tools.length == 1 ? 'tool' : 'tools'} found',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (_hasActiveFilters)
                TextButton(
                  onPressed: _clearAllFilters,
                  child: const Text('Reset filters'),
                ),
            ],
          ),
        ),
        Expanded(
          child: tools.isEmpty
              ? _EmptyDirectoryState(onReset: _clearAllFilters)
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: tools.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final tool = tools[index];
                    return ToolCard(
                      tool: tool,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ToolDetailScreen(tool: tool),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _EmptyDirectoryState extends StatelessWidget {
  const _EmptyDirectoryState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              'No matching tools',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Try another name, craft category, origin, or purpose.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: onReset,
              child: const Text('Reset filters'),
            ),
          ],
        ),
      ),
    );
  }
}
