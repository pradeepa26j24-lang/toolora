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
  String? _selectedEra;
  String? _selectedMaterial;
  String? _selectedUsage;
  _CatalogSort _sort = _CatalogSort.name;

  static const List<String> _quickQueries = [
    'Kanna',
    'Weaving',
    'Japan',
    'Grinding',
  ];

  late final List<String> _origins =
      (kSeedTools.map((t) => t.region).toSet().toList()..sort());
  late final List<String> _eras =
      (kSeedTools.map((t) => t.era).toSet().toList()..sort());
  late final List<String> _materials =
      (kSeedTools.expand((t) => t.materials).toSet().toList()..sort());
  late final List<String> _usages =
      (kSeedTools.map((t) => t.purpose).toSet().toList()..sort());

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
      if (_selectedEra != null && tool.era != _selectedEra) {
        return false;
      }
      if (_selectedMaterial != null &&
          !tool.materials.contains(_selectedMaterial)) {
        return false;
      }
      if (_selectedUsage != null && tool.purpose != _selectedUsage) {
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

  int get _activeFacetCount {
    var count = 0;
    if (_selectedCategory != null) count++;
    if (_selectedOrigin != null) count++;
    if (_selectedEra != null) count++;
    if (_selectedMaterial != null) count++;
    if (_selectedUsage != null) count++;
    return count;
  }

  bool get _hasActiveFilters =>
      _query.trim().isNotEmpty || _activeFacetCount > 0;

  void _clearAllFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedCategory = null;
      _selectedOrigin = null;
      _selectedEra = null;
      _selectedMaterial = null;
      _selectedUsage = null;
    });
  }

  void _openFilterSheet() {
    CraftCategory? tempCategory = _selectedCategory;
    String? tempOrigin = _selectedOrigin;
    String? tempEra = _selectedEra;
    String? tempMaterial = _selectedMaterial;
    String? tempUsage = _selectedUsage;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Filter Traditional Tools',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          TextButton(
                            onPressed: () {
                              setSheetState(() {
                                tempCategory = null;
                                tempOrigin = null;
                                tempEra = null;
                                tempMaterial = null;
                                tempUsage = null;
                              });
                            },
                            child: const Text('Reset All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _FilterDropdown<CraftCategory?>(
                        label: 'Tool Type',
                        icon: Icons.category_outlined,
                        value: tempCategory,
                        allLabel: 'All Tool Types',
                        items: CraftCategory.values
                            .map(
                              (c) => DropdownMenuItem<CraftCategory?>(
                                value: c,
                                child: Text(c.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setSheetState(() => tempCategory = v),
                      ),
                      const SizedBox(height: 12),
                      _FilterDropdown<String?>(
                        label: 'Origin',
                        icon: Icons.public_rounded,
                        value: tempOrigin,
                        allLabel: 'All Origins',
                        items: _origins
                            .map(
                              (o) => DropdownMenuItem<String?>(
                                value: o,
                                child: Text(o, overflow: TextOverflow.ellipsis),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setSheetState(() => tempOrigin = v),
                      ),
                      const SizedBox(height: 12),
                      _FilterDropdown<String?>(
                        label: 'Era',
                        icon: Icons.history_edu_rounded,
                        value: tempEra,
                        allLabel: 'All Eras',
                        items: _eras
                            .map(
                              (e) => DropdownMenuItem<String?>(
                                value: e,
                                child: Text(e, overflow: TextOverflow.ellipsis),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setSheetState(() => tempEra = v),
                      ),
                      const SizedBox(height: 12),
                      _FilterDropdown<String?>(
                        label: 'Material',
                        icon: Icons.layers_outlined,
                        value: tempMaterial,
                        allLabel: 'All Materials',
                        items: _materials
                            .map(
                              (m) => DropdownMenuItem<String?>(
                                value: m,
                                child: Text(m, overflow: TextOverflow.ellipsis),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setSheetState(() => tempMaterial = v),
                      ),
                      const SizedBox(height: 12),
                      _FilterDropdown<String?>(
                        label: 'Usage',
                        icon: Icons.build_circle_outlined,
                        value: tempUsage,
                        allLabel: 'All Usages',
                        items: _usages
                            .map(
                              (u) => DropdownMenuItem<String?>(
                                value: u,
                                child: Text(u, overflow: TextOverflow.ellipsis),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setSheetState(() => tempUsage = v),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                            setState(() {
                              _selectedCategory = tempCategory;
                              _selectedOrigin = tempOrigin;
                              _selectedEra = tempEra;
                              _selectedMaterial = tempMaterial;
                              _selectedUsage = tempUsage;
                            });
                            Navigator.of(context).pop();
                          },
                          child: const Text('Apply Filters'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tools = _filteredTools;
    final activeCount = _activeFacetCount;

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
                child: OutlinedButton.icon(
                  onPressed: _openFilterSheet,
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: Text(
                    activeCount > 0 ? 'Filters ($activeCount)' : 'Filters',
                  ),
                  style: OutlinedButton.styleFrom(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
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
                    vertical: 11,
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
        if (_selectedOrigin != null ||
            _selectedEra != null ||
            _selectedMaterial != null ||
            _selectedUsage != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (_selectedOrigin != null)
                    InputChip(
                      label: Text('Origin: $_selectedOrigin'),
                      onDeleted: () => setState(() => _selectedOrigin = null),
                    ),
                  if (_selectedEra != null)
                    InputChip(
                      label: Text('Era: $_selectedEra'),
                      onDeleted: () => setState(() => _selectedEra = null),
                    ),
                  if (_selectedMaterial != null)
                    InputChip(
                      label: Text('Material: $_selectedMaterial'),
                      onDeleted: () =>
                          setState(() => _selectedMaterial = null),
                    ),
                  if (_selectedUsage != null)
                    InputChip(
                      label: Text('Usage: $_selectedUsage'),
                      onDeleted: () => setState(() => _selectedUsage = null),
                    ),
                ],
              ),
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

class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.icon,
    required this.value,
    required this.allLabel,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final T? value;
  final String allLabel;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 19),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        isDense: true,
      ),
      items: [
        DropdownMenuItem<T>(
          value: null,
          child: Text(allLabel),
        ),
        ...items,
      ],
      onChanged: onChanged,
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
              'Try another name, tool type, origin, era, material, or usage.',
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
