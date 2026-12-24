import 'package:flutter/material.dart';

import 'screens/home_shell.dart';
import 'screens/onboarding_screen.dart';
import 'screens/splash_screen.dart';
import 'services/offline_storage_service.dart';
import 'state/saved_collections_controller.dart';
import 'theme/app_theme.dart';

/// Root widget for the Toolora application.
class TooloraApp extends StatefulWidget {
  const TooloraApp({
    super.key,
    this.showOnboarding = false,
    this.showSplash = false,
  });

  final bool showOnboarding;
  final bool showSplash;

  @override
  State<TooloraApp> createState() => _TooloraAppState();
}

class _TooloraAppState extends State<TooloraApp> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _largeText = false;
  late bool _showSplash = widget.showSplash;
  late bool _showOnboarding = widget.showOnboarding;
  final SavedCollectionsController _savedController =
      SavedCollectionsController(storage: OfflineStorageService());

  @override
  void initState() {
    super.initState();
    _savedController.loadOfflineState();
  }

  @override
  void dispose() {
    _savedController.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _toggleLargeText() {
    setState(() => _largeText = !_largeText);
  }

  @override
  Widget build(BuildContext context) {
    final Widget home;
    if (_showSplash) {
      home = SplashScreen(
        onFinished: () => setState(() => _showSplash = false),
      );
    } else if (_showOnboarding) {
      home = OnboardingScreen(
        onComplete: () => setState(() => _showOnboarding = false),
      );
    } else {
      home = HomeShell(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
        isLargeText: _largeText,
        onToggleLargeText: _toggleLargeText,
      );
    }

    return SavedCollectionsScope(
      controller: _savedController,
      child: MaterialApp(
        title: 'Toolora',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: _themeMode,
        builder: (context, child) {
          if (child == null) return const SizedBox.shrink();
          final currentScale = MediaQuery.textScalerOf(context).scale(1.0);
          final targetScale =
              _largeText ? (currentScale * 1.15).clamp(1.15, 1.5) : currentScale;
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(targetScale),
            ),
            child: child,
          );
        },
        home: home,
      ),
    );
  }
}
