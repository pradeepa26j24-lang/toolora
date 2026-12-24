import 'package:flutter/material.dart';

import '../theme/heritage_colors.dart';

/// Custom-painted Toolora heritage emblem inspired by traditional
/// joinery, archival compass geometry, and warm terracotta/ochre craft.
class TooloraAppIcon extends StatelessWidget {
  const TooloraAppIcon({
    super.key,
    this.size = 48,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: 'Toolora heritage emblem',
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _TooloraIconPainter(),
        ),
      ),
    );
  }
}

class _TooloraIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final radius = Radius.circular(size.width * 0.24);
    final rrect = RRect.fromRectAndRadius(rect, radius);

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          HeritageColors.terracotta,
          HeritageColors.antiqueOchre,
        ],
      ).createShader(rect);
    canvas.drawRRect(rrect, bgPaint);

    final center = Offset(size.width / 2, size.height / 2);
    final ringPaint = Paint()
      ..color = HeritageColors.lightBackground.withValues(alpha: 0.32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = (size.width * 0.025).clamp(1.0, 4.0);
    canvas.drawCircle(center, size.width * 0.36, ringPaint);

    final emblemPaint = Paint()
      ..color = HeritageColors.lightBackground
      ..style = PaintingStyle.fill;

    // Stylized T-joinery / mallet-and-chisel monogram
    final barHeight = size.height * 0.1;
    final barWidth = size.width * 0.44;
    final topBar = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx, size.height * 0.35),
        width: barWidth,
        height: barHeight,
      ),
      Radius.circular(barHeight * 0.35),
    );
    canvas.drawRRect(topBar, emblemPaint);

    final stemWidth = size.width * 0.11;
    final stemHeight = size.height * 0.34;
    final stem = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx, size.height * 0.54),
        width: stemWidth,
        height: stemHeight,
      ),
      Radius.circular(stemWidth * 0.35),
    );
    canvas.drawRRect(stem, emblemPaint);

    // Subtle curved arch below representing the artisan's craft arc
    final archPaint = Paint()
      ..color = HeritageColors.lightBackground
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = (size.width * 0.045).clamp(1.5, 6.0);
    final archPath = Path()
      ..moveTo(size.width * 0.36, size.height * 0.72)
      ..quadraticBezierTo(
        center.dx,
        size.height * 0.62,
        size.width * 0.64,
        size.height * 0.72,
      );
    canvas.drawPath(archPath, archPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
