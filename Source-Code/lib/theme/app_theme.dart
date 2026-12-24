import 'package:flutter/material.dart';

import 'heritage_colors.dart';

/// Material 3 light and dark themes with readable typography,
/// accessible button targets, and a cultural heritage aesthetic.
abstract final class AppTheme {
  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: HeritageColors.terracotta,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFF6DFD6),
      onPrimaryContainer: Color(0xFF421709),
      secondary: HeritageColors.indigoSlate,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFDCE6EE),
      onSecondaryContainer: Color(0xFF16242E),
      tertiary: HeritageColors.antiqueOchre,
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFF6E8CE),
      onTertiaryContainer: Color(0xFF3D2806),
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: HeritageColors.lightBackground,
      onSurface: HeritageColors.lightInk,
      surfaceContainerHighest: HeritageColors.lightSurfaceVariant,
      onSurfaceVariant: HeritageColors.lightMutedInk,
      outline: HeritageColors.lightBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      cardColor: HeritageColors.lightSurface,
      borderColor: HeritageColors.lightBorder,
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: HeritageColors.darkTerracotta,
      onPrimary: Color(0xFF3B1508),
      primaryContainer: Color(0xFF5B2614),
      onPrimaryContainer: Color(0xFFFBE1D8),
      secondary: HeritageColors.darkIndigo,
      onSecondary: Color(0xFF13232E),
      secondaryContainer: Color(0xFF283B48),
      onSecondaryContainer: Color(0xFFDCE8F1),
      tertiary: HeritageColors.darkOchre,
      onTertiary: Color(0xFF332204),
      tertiaryContainer: Color(0xFF4F3810),
      onTertiaryContainer: Color(0xFFF8E7C8),
      error: Color(0xFFF2B8B5),
      onError: Color(0xFF601410),
      surface: HeritageColors.darkBackground,
      onSurface: HeritageColors.darkInk,
      surfaceContainerHighest: HeritageColors.darkSurfaceVariant,
      onSurfaceVariant: HeritageColors.darkMutedInk,
      outline: HeritageColors.darkBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      cardColor: HeritageColors.darkSurface,
      borderColor: HeritageColors.darkBorder,
    );
  }

  static TextTheme _buildReadableTextTheme(ColorScheme scheme) {
    final base = Typography.material2021().englishLike;
    return base.copyWith(
      headlineSmall: base.headlineSmall?.copyWith(
        fontSize: 24,
        height: 1.28,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
        color: scheme.onSurface,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 20,
        height: 1.32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: scheme.onSurface,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontSize: 16,
        height: 1.38,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontSize: 14,
        height: 1.35,
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.5,
        color: scheme.onSurface,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontSize: 14.5,
        height: 1.5,
        color: scheme.onSurface,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontSize: 13,
        height: 1.45,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
      ),
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color cardColor,
    required Color borderColor,
  }) {
    const minTouchTarget = Size(48, 48);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      textTheme: _buildReadableTextTheme(colorScheme),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: minTouchTarget,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minTouchTarget,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 44),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: minTouchTarget,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: BorderSide(color: borderColor),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: borderColor),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: cardColor,
        indicatorColor: colorScheme.primaryContainer,
      ),
    );
  }
}
