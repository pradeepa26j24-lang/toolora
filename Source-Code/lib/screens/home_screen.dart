import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/data/traditional_tools_data.dart';
import '../models/traditional_tool.dart';
import '../services/tool_search_service.dart';
import '../theme/app_theme.dart';
import '../utils/responsive_layout.dart';
import '../widgets/favorite_heart_button.dart';
import '../widgets/tool_illustration.dart';
import '../widgets/toolora_card.dart';
import 'tool_detail_screen.dart';
import 'tool_gallery_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onExploreTap});

  final VoidCallback? onExploreTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TraditionalTool> get _displayedTools {
    if (_query.trim().isEmpty) {
      return TraditionalToolsData.popularTools;
    }
    return ToolSearchService.search(TraditionalToolsData.tools, _query);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final tools = _displayedTools;
    final isSearching = _query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.handyman_rounded,
                color: theme.colorScheme.onPrimary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                AppConstants.appName,
                style: theme.textTheme.titleLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('home_gallery_button'),
            tooltip: 'Open Photo Gallery',
            icon: const Icon(Icons.photo_library_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ToolGalleryScreen(),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              label: const Text('Heritage'),
              backgroundColor: isDark ? AppColors.darkBeige : AppColors.beige,
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final hPad = ResponsiveLayout.horizontalPadding(width);
          final columns = ResponsiveLayout.gridColumns(width);
          final aspectRatio = ResponsiveLayout.gridAspectRatio(width);

          return ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 28),
              children: [
          // Welcome & Message
          Text(
            'Welcome back!',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Explore heritage crafts, farming tools, and timeless everyday instruments.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          // Search Bar
          TextField(
            key: const Key('home_search_field'),
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search traditional tools, crafts, or regions...',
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
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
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
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: theme.colorScheme.primary,
                  width: 1.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Featured Banner
          TooloraCard(
            backgroundColor: theme.colorScheme.primary,
            borderColor: Colors.transparent,
            onTap: widget.onExploreTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'FEATURED COLLECTION',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onPrimary,
                      fontSize: 11,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Discover Traditional Tools',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Handcrafted instruments shaped by generations of skill, sustainability, and purpose.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Popular Traditional Tools Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isSearching ? 'Search Results' : 'Popular Traditional Tools',
                style: theme.textTheme.titleLarge,
              ),
              Text(
                '${tools.length} items',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (tools.isEmpty)
            TooloraCard(
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 40,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'No matching tools found',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try searching by tool name, category, or region.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tools.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: aspectRatio,
              ),
              itemBuilder: (context, index) {
                final tool = tools[index];
                return TooloraCard(
                  backgroundColor:
                      isDark ? AppColors.darkCard : AppColors.creamCard,
                  padding: const EdgeInsets.all(16),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ToolDetailScreen(tool: tool),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ToolIllustration(tool: tool, size: 46),
                          FavoriteHeartButton(toolId: tool.id, compact: true),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        tool.name,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tool.description,
                        style:
                            theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
              ],
            ),
          );
        },
      ),
    );
  }
}
