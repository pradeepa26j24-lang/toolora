import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/craft_category.dart';

/// Custom-drawn heritage vector illustration for traditional tools.
class ToolIllustration extends StatelessWidget {
  const ToolIllustration({
    super.key,
    required this.category,
    this.width = double.infinity,
    this.height = 124,
    this.borderRadius = 16,
  });

  final CraftCategory category;
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final accent = category.accentColor;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        width: width,
        height: height,
        child: CustomPaint(
          painter: _HeritageCraftPainter(
            category: category,
            accent: accent,
            isDark: Theme.of(context).brightness == Brightness.dark,
          ),
          child: Align(
            alignment: Alignment.center,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.18),
                shape: BoxShape.circle,
                border: Border.all(
                  color: accent.withValues(alpha: 0.45),
                  width: 1.5,
                ),
              ),
              child: Icon(
                category.icon,
                color: accent,
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeritageCraftPainter extends CustomPainter {
  const _HeritageCraftPainter({
    required this.category,
    required this.accent,
    required this.isDark,
  });

  final CraftCategory category;
  final Color accent;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final bgRect = Offset.zero & size;
    final basePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          accent.withValues(alpha: isDark ? 0.24 : 0.16),
          accent.withValues(alpha: isDark ? 0.08 : 0.05),
        ],
      ).createShader(bgRect);
    canvas.drawRect(bgRect, basePaint);

    final linePaint = Paint()
      ..color = accent.withValues(alpha: isDark ? 0.22 : 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final center = Offset(size.width / 2, size.height / 2);

    // Subtle archival compass rings common to all illustrations
    for (final radius in [36.0, 52.0, 68.0]) {
      canvas.drawCircle(center, radius, linePaint);
    }

    switch (category) {
      case CraftCategory.farming:
        // Sweeping terrace contours
        for (var i = 0; i < 4; i++) {
          final y = size.height * (0.25 + i * 0.18);
          final path = Path()
            ..moveTo(0, y)
            ..quadraticBezierTo(size.width * 0.5, y - 18, size.width, y);
          canvas.drawPath(path, linePaint);
        }
      case CraftCategory.cooking:
        // Concentric hearth ripples
        for (var r = 18.0; r < size.width * 0.6; r += 22.0) {
          canvas.drawArc(
            Rect.fromCircle(center: Offset(size.width * 0.85, size.height), radius: r),
            math.pi,
            math.pi / 2,
            false,
            linePaint,
          );
        }
      case CraftCategory.crafting:
        // Potter's wheel radial symmetry
        for (var i = 0; i < 8; i++) {
          final angle = (math.pi * 2 / 8) * i;
          final end = Offset(
            center.dx + math.cos(angle) * 72,
            center.dy + math.sin(angle) * 72,
          );
          canvas.drawLine(center, end, linePaint);
        }
      case CraftCategory.weaving:
        // Warp and weft grid motif
        for (var x = 16.0; x < size.width; x += 24.0) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
        }
        for (var y = 16.0; y < size.height; y += 24.0) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
        }
      case CraftCategory.woodworking:
        // Woodgrain rings and joinery lines
        for (var i = 1; i <= 5; i++) {
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(size.width * 0.18, size.height * 0.5),
              width: i * 32.0,
              height: i * 20.0,
            ),
            linePaint,
          );
        }
      case CraftCategory.metalwork:
        // Hammered facets and sparks
        final facetPaint = Paint()
          ..color = accent.withValues(alpha: isDark ? 0.18 : 0.12)
          ..style = PaintingStyle.fill;
        for (var i = 0; i < 5; i++) {
          final x = size.width * (0.12 + i * 0.2);
          final y = size.height * (i.isEven ? 0.25 : 0.72);
          canvas.drawRect(
            Rect.fromCenter(center: Offset(x, y), width: 10, height: 10),
            facetPaint,
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _HeritageCraftPainter oldDelegate) {
    return oldDelegate.category != category ||
        oldDelegate.accent != accent ||
        oldDelegate.isDark != isDark;
  }
}
