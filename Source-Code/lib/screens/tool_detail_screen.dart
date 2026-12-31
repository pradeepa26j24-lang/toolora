import 'package:material_ui/material_ui.dart';

import '../core/data/traditional_tools_data.dart';
import '../models/traditional_tool.dart';
import '../theme/app_theme.dart';
import '../utils/responsive_layout.dart';
import '../widgets/favorite_heart_button.dart';
import '../widgets/tool_illustration.dart';
import '../widgets/toolora_card.dart';
import 'tool_gallery_screen.dart';

class ToolDetailScreen extends StatelessWidget {
  const ToolDetailScreen({
    super.key,
    required this.tool,
  });

  final TraditionalTool tool;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(tool.name),
        actions: [
          FavoriteHeartButton(toolId: tool.id),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final hPad = ResponsiveLayout.horizontalPadding(constraints.maxWidth);
          final imageHeight =
              constraints.maxWidth >= ResponsiveLayout.tabletBreakpoint
                  ? 280.0
                  : 220.0;
          return ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 32),
              children: [
          GestureDetector(
            key: const Key('detail_image_fullscreen_trigger'),
            onTap: () {
              final index = TraditionalToolsData.tools.indexOf(tool);
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ToolGalleryScreen(
                    initialIndex: index < 0 ? 0 : index,
                  ),
                ),
              );
            },
            child: Stack(
              children: [
                ToolIllustration(
                  tool: tool,
                  width: double.infinity,
                  height: imageHeight,
                  borderRadius: 24,
                ),
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.darkBg.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.zoom_out_map_rounded,
                          color: AppColors.cream,
                          size: 16,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Fullscreen & Zoom',
                          style: TextStyle(
                            color: AppColors.cream,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                label: Text(tool.category),
                backgroundColor:
                    isDark ? AppColors.darkGreenSoft : AppColors.greenSoft,
                labelStyle: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Chip(
                label: Text(tool.region),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            tool.name,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          TooloraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Description',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  tool.description,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TooloraCard(
            backgroundColor: isDark ? AppColors.darkBeige : AppColors.beige,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.history_edu_rounded,
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'History & Heritage',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  tool.history,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TooloraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.handyman_rounded,
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Traditional Uses',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  tool.primaryUse,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Materials: ${tool.materials}',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Primary Users: ${tool.users}',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TooloraCard(
            backgroundColor:
                isDark ? AppColors.darkGreenSoft : AppColors.greenSoft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      color: theme.colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Interesting Fact',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  TraditionalToolsData.factFor(tool),
                  style: theme.textTheme.bodyLarge,
                ),
              ],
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
