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

    return Container(
      width: resolvedWidth,
      height: resolvedHeight,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.network(
        tool.imageUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _VectorFallback(
            tool: tool,
            size: resolvedHeight,
            isDark: isDark,
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _VectorFallback(
            tool: tool,
            size: resolvedHeight,
            isDark: isDark,
          );
        },
      ),
    );
  }
}

class _VectorFallback extends StatelessWidget {
  const _VectorFallback({
    required this.tool,
    required this.size,
    required this.isDark,
  });

  final TraditionalTool tool;
  final double size;
  final bool isDark;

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
        Icon(
          tool.icon,
          size: (size * 0.44).clamp(22, 84),
          color: theme.colorScheme.primary,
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
