import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // Light palette: Cream, Beige, Warm Brown, Forest Green
  static const Color cream = Color(0xFFFAF6F0);
  static const Color creamCard = Color(0xFFFFFDF9);
  static const Color beige = Color(0xFFEFE6D8);
  static const Color beigeBorder = Color(0xFFE2D5C1);
  static const Color brown = Color(0xFF5C4033);
  static const Color brownMuted = Color(0xFF7D6352);
  static const Color green = Color(0xFF2F6F4E);
  static const Color greenSoft = Color(0xFFDCEBE2);

  // Dark palette: Espresso Brown, Warm Charcoal, Cream, Sage Green
  static const Color darkBg = Color(0xFF1A1512);
  static const Color darkCard = Color(0xFF261F1B);
  static const Color darkBeige = Color(0xFF332A24);
  static const Color darkBorder = Color(0xFF453931);
  static const Color sageGreen = Color(0xFF6BB58B);
  static const Color darkGreenSoft = Color(0xFF223B2D);
}

abstract final class AppTheme {
  static TextTheme _buildTextTheme(Color primaryText, Color secondaryText) {
    return TextTheme(
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: primaryText,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: primaryText,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: primaryText,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.45,
        color: primaryText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.4,
        color: secondaryText,
      ),
      labelLarge: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: primaryText,
      ),
    );
  }

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.green,
      brightness: Brightness.light,
      primary: AppColors.green,
      onPrimary: AppColors.creamCard,
      secondary: AppColors.brown,
      onSecondary: AppColors.creamCard,
      surface: AppColors.creamCard,
      onSurface: AppColors.brown,
      surfaceContainerHighest: AppColors.beige,
      outlineVariant: AppColors.beigeBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.cream,
      textTheme: _buildTextTheme(AppColors.brown, AppColors.brownMuted),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.brown,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.creamCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
          side: BorderSide(color: AppColors.beigeBorder, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.beige,
        labelStyle: const TextStyle(
          color: AppColors.brown,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        side: BorderSide.none,
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.sageGreen,
      brightness: Brightness.dark,
      primary: AppColors.sageGreen,
      onPrimary: AppColors.darkBg,
      secondary: AppColors.beige,
      onSecondary: AppColors.darkBg,
      surface: AppColors.darkCard,
      onSurface: AppColors.cream,
      surfaceContainerHighest: AppColors.darkBeige,
      outlineVariant: AppColors.darkBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkBg,
      textTheme: _buildTextTheme(AppColors.cream, AppColors.beigeBorder),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
          side: BorderSide(color: AppColors.darkBorder, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.darkBeige,
        labelStyle: const TextStyle(
          color: AppColors.cream,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        side: BorderSide.none,
      ),
    );
  }
}
