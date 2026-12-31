import 'package:material_ui/material_ui.dart';

import '../models/traditional_tool.dart';
import '../theme/app_theme.dart';

class ToolIllustration extends StatelessWidget {
  const ToolIllustration({
    super.key,
    required this.tool,
    this.size = 72,
  });

  final TraditionalTool tool;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = isDark ? AppColors.darkGreenSoft : AppColors.greenSoft;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.beigeBorder;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Stack(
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
            size: size * 0.48,
            color: theme.colorScheme.primary,
          ),
          Positioned(
            right: 6,
            bottom: 6,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: isDark ? AppColors.beige : AppColors.brown,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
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
