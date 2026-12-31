import 'package:material_ui/material_ui.dart';

import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import '../widgets/favorite_heart_button.dart';
import '../widgets/tool_illustration.dart';
import '../widgets/toolora_card.dart';
import 'tool_detail_screen.dart';
import 'tool_gallery_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ListenableBuilder(
      listenable: FavoritesService.instance,
      builder: (context, _) {
        final favorites = FavoritesService.instance.favoriteTools;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Saved Tools'),
            actions: [
              if (favorites.isNotEmpty)
                TextButton(
                  key: const Key('saved_clear_all_button'),
                  onPressed: () => FavoritesService.instance.clearAll(),
                  child: const Text('Clear All'),
                ),
            ],
          ),
          body: favorites.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: TooloraCard(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkGreenSoft
                                  : AppColors.greenSoft,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(
                              Icons.favorite_border_rounded,
                              size: 30,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No saved tools yet',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Tap the heart icon on any traditional tool to save it here.',
                            style: theme.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  children: [
                    TooloraCard(
                      backgroundColor:
                          isDark ? AppColors.darkBeige : AppColors.beige,
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Saved Collection',
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${favorites.length} favourite ${favorites.length == 1 ? 'tool' : 'tools'}',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          FilledButton.tonalIcon(
                            key: const Key('saved_view_gallery_button'),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      ToolGalleryScreen(tools: favorites),
                                ),
                              );
                            },
                            icon: const Icon(Icons.photo_library_outlined),
                            label: const Text('Gallery'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...favorites.map(
                      (tool) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: TooloraCard(
                          padding: const EdgeInsets.all(14),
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
                              Stack(
                                children: [
                                  ToolIllustration(
                                    tool: tool,
                                    width: double.infinity,
                                    height: 140,
                                    borderRadius: 18,
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: (isDark
                                                ? AppColors.darkCard
                                                : AppColors.creamCard)
                                            .withValues(alpha: 0.9),
                                        shape: BoxShape.circle,
                                      ),
                                      child: FavoriteHeartButton(
                                        toolId: tool.id,
                                        compact: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      tool.name,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Chip(label: Text(tool.category)),
                                ],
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
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
