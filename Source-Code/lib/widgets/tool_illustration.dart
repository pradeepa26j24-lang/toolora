import 'package:material_ui/material_ui.dart';

import '../models/traditional_tool.dart';
import '../theme/app_theme.dart';

class ToolIllustration extends StatelessWidget {
  const ToolIllustration({
    super.key,
    required this.tool,
    this.size = 72,
    this.width,
    this.height,
    this.borderRadius = 18,
  });

  final TraditionalTool tool;
  final double size;
  final double? width;
  final double? height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = isDark ? AppColors.darkGreenSoft : AppColors.greenSoft;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.beigeBorder;
    final resolvedWidth = width ?? size;
    final resolvedHeight = height ?? size;
    final url = tool.imageUrl.trim();

    return Container(
      width: resolvedWidth,
      height: resolvedHeight,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: url.isEmpty
          ? _ImagePlaceholder(
              tool: tool,
              size: resolvedHeight,
              isDark: isDark,
              showLabel: resolvedHeight >= 120,
            )
          : Image.network(
              url,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                final expected = loadingProgress.expectedTotalBytes;
                final progress = expected != null && expected > 0
                    ? loadingProgress.cumulativeBytesLoaded / expected
                    : null;
                return _LoadingPlaceholder(
                  size: resolvedHeight,
                  progress: progress,
                  isDark: isDark,
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return _ImagePlaceholder(
                  tool: tool,
                  size: resolvedHeight,
                  isDark: isDark,
                  showLabel: resolvedHeight >= 120,
                );
              },
            ),
    );
  }
}

class _LoadingPlaceholder extends StatelessWidget {
  const _LoadingPlaceholder({
    required this.size,
    required this.progress,
    required this.isDark,
  });

  final double size;
  final double? progress;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final indicatorSize = (size * 0.28).clamp(18.0, 36.0);

    return Container(
      color: isDark ? AppColors.darkBeige : AppColors.beige,
      alignment: Alignment.center,
      child: SizedBox(
        width: indicatorSize,
        height: indicatorSize,
        child: CircularProgressIndicator(
          value: progress,
          strokeWidth: 2.5,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({
    required this.tool,
    required this.size,
    required this.isDark,
    required this.showLabel,
  });

  final TraditionalTool tool;
  final double size;
  final bool isDark;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _ToolBackdropPainter(
              accent: (isDark ? AppColors.darkBeige : AppColors.beige)
                  .withValues(alpha: 0.7),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              tool.icon,
              size: (size * 0.42).clamp(22, 76),
              color: theme.colorScheme.primary,
            ),
            if (showLabel) ...[
              const SizedBox(height: 8),
              Text(
                tool.category,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _ToolBackdropPainter extends CustomPainter {
  const _ToolBackdropPainter({required this.accent});

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = accent;
    canvas.drawCircle(
      Offset(size.width * 0.28, size.height * 0.28),
      size.shortestSide * 0.22,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ToolBackdropPainter oldDelegate) {
    return oldDelegate.accent != accent;
  }
}
