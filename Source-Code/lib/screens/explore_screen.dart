import 'package:material_ui/material_ui.dart';

import '../core/data/traditional_tools_data.dart';
import '../services/tool_search_service.dart';
import '../theme/app_theme.dart';
import '../utils/responsive_layout.dart';
import '../widgets/favorite_heart_button.dart';
import '../widgets/tool_illustration.dart';
import '../widgets/toolora_card.dart';
import 'category_tools_screen.dart';
import 'tool_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> get _categories => [
        'All',
        ...TraditionalToolsData.categories.map((c) => c.name),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final byCategory = _selectedCategory == 'All'
        ? TraditionalToolsData.tools
        : TraditionalToolsData.tools
            .where((t) => t.category == _selectedCategory)
            .toList(growable: false);
    final filtered = ToolSearchService.search(byCategory, _query);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Tools'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final hPad = ResponsiveLayout.horizontalPadding(constraints.maxWidth);
          return ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 28),
              children: [
          TextField(
            key: const Key('explore_search_field'),
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search by tool name or category...',
              prefixIcon: Icon(
                Icons.search_rounded,
                color: theme.colorScheme.primary,
              ),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: isDark ? AppColors.darkCard : AppColors.creamCard,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.beigeBorder,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.beigeBorder,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Categories',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 104,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: TraditionalToolsData.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final category = TraditionalToolsData.categories[index];
                final isSelected = _selectedCategory == category.name;
                return SizedBox(
                  width: 148,
                  child: TooloraCard(
                    padding: const EdgeInsets.all(14),
                    backgroundColor: isSelected
                        ? theme.colorScheme.primary
                        : (isDark ? AppColors.darkCard : AppColors.creamCard),
                    borderColor: isSelected ? Colors.transparent : null,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CategoryToolsScreen(category: category),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          category.icon,
                          color: isSelected
                              ? theme.colorScheme.onPrimary
                              : theme.colorScheme.primary,
                        ),
                        Text(
                          category.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: 14,
                            color: isSelected
                                ? theme.colorScheme.onPrimary
                                : null,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories.map((cat) {
              final selected = cat == _selectedCategory;
              return ChoiceChip(
                label: Text(cat),
                selected: selected,
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            }).toList(growable: false),
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (tool) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TooloraCard(
                padding: const EdgeInsets.all(16),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ToolDetailScreen(tool: tool),
                    ),
                  );
                },
                child: Row(
                  children: [
                    ToolIllustration(tool: tool, size: 64),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tool.name, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(
                            '${tool.category} • ${tool.region}',
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tool.description,
                            style: theme.textTheme.bodyMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    FavoriteHeartButton(toolId: tool.id, compact: true),
                  ],
                ),
              ),
            ),
          ),
              ],
            ),
          );
        },
      ),
    );
  }
}
