import 'package:material_ui/material_ui.dart';

import '../core/data/traditional_tools_data.dart';
import '../theme/app_theme.dart';
import '../widgets/toolora_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedCategory = 'All';

  List<String> get _categories {
    final cats = TraditionalToolsData.tools
        .map((t) => t.category)
        .toSet()
        .toList()
      ..sort();
    return ['All', ...cats];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final filtered = _selectedCategory == 'All'
        ? TraditionalToolsData.tools
        : TraditionalToolsData.tools
            .where((t) => t.category == _selectedCategory)
            .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Tools'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final selected = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (tool) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TooloraCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkGreenSoft
                            : AppColors.greenSoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(tool.icon, color: theme.colorScheme.primary),
                    ),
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
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
