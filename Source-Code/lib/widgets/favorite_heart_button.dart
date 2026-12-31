import 'package:material_ui/material_ui.dart';

import '../services/favorites_service.dart';

class FavoriteHeartButton extends StatelessWidget {
  const FavoriteHeartButton({
    super.key,
    required this.toolId,
    this.compact = false,
  });

  final String toolId;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: FavoritesService.instance,
      builder: (context, _) {
        final isSaved = FavoritesService.instance.isFavorite(toolId);
        return IconButton(
          key: Key('heart_button_$toolId'),
          visualDensity: compact ? VisualDensity.compact : VisualDensity.standard,
          tooltip: isSaved ? 'Remove from favorites' : 'Save to favorites',
          icon: Icon(
            isSaved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: isSaved
                ? const Color(0xFFB84A39)
                : theme.colorScheme.onSurfaceVariant,
          ),
          onPressed: () {
            FavoritesService.instance.toggleFavorite(toolId);
          },
        );
      },
    );
  }
}
