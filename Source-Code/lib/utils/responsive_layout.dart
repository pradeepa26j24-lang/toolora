import 'package:material_ui/material_ui.dart';

abstract final class ResponsiveLayout {
  static const double compactBreakpoint = 360;
  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 900;
  static const double maxContentWidth = 720;

  static int gridColumns(double width) {
    if (width >= desktopBreakpoint) return 4;
    if (width >= tabletBreakpoint) return 3;
    return 2;
  }

  static double gridAspectRatio(double width) {
    if (width < compactBreakpoint) return 0.82;
    if (width >= tabletBreakpoint) return 1.02;
    return 0.92;
  }

  static double horizontalPadding(double width) {
    if (width < compactBreakpoint) return 14;
    if (width >= tabletBreakpoint) return 28;
    return 20;
  }
}

class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: ResponsiveLayout.maxContentWidth,
        ),
        child: child,
      ),
    );
  }
}
