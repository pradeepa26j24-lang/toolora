import 'package:flutter/material.dart';

import 'heritage_colors.dart';

/// Material 3 light and dark themes with a cultural heritage aesthetic.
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

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color cardColor,
    required Color borderColor,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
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
    );
  }
}
