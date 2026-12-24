import 'package:flutter/material.dart';

/// Responsive layout breakpoints and centered reading-width helper
/// supporting phones, tablets, and desktop/web screens.
abstract final class ResponsiveLayout {
  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1080;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static int categoryGridColumns(double width) {
    if (width >= 960) return 3;
    if (width >= 600) return 3;
    return 2;
  }

  static double maxContentWidth(double width) {
    if (width >= desktopBreakpoint) return 1040;
    if (width >= tabletBreakpoint) return 820;
    return double.infinity;
  }
}

/// Centers content within a readable maximum width on larger screens.
class ResponsiveContentFrame extends StatelessWidget {
  const ResponsiveContentFrame({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final maxWidth = ResponsiveLayout.maxContentWidth(width);

    if (maxWidth.isInfinite) {
      return child;
    }

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
