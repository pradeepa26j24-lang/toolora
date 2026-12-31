import 'package:material_ui/material_ui.dart';

import '../core/data/traditional_tools_data.dart';
import '../models/tool_category.dart';
import '../theme/app_theme.dart';
import '../widgets/favorite_heart_button.dart';
import '../widgets/tool_illustration.dart';
import '../widgets/toolora_card.dart';
import 'tool_detail_screen.dart';

class CategoryToolsScreen extends StatelessWidget {
  const CategoryToolsScreen({
    super.key,
    required this.category,
  });

  final ToolCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final tools = TraditionalToolsData.tools
        .where((tool) => tool.category == category.name)
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          TooloraCard(
            backgroundColor: isDark ? AppColors.darkBeige : AppColors.beige,
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    category.icon,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${category.name} Tools',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category.description,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...tools.map(
            (tool) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ToolIllustration(tool: tool, size: 76),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tool.name,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkBeige
                                  : AppColors.beige,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              tool.region,
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontSize: 11,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tool.description,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Materials: ${tool.materials}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Users: ${tool.users}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                            ),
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
  }
}
