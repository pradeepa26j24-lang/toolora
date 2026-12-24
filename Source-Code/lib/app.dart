import 'package:flutter/material.dart';

import 'screens/home_shell.dart';
import 'screens/onboarding_screen.dart';
import 'services/offline_storage_service.dart';
import 'state/saved_collections_controller.dart';
import 'theme/app_theme.dart';

/// Root widget for the Toolora application.
class TooloraApp extends StatefulWidget {
  const TooloraApp({
    super.key,
    this.showOnboarding = false,
  });

  final bool showOnboarding;

  @override
  State<TooloraApp> createState() => _TooloraAppState();
}

class _TooloraAppState extends State<TooloraApp> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _largeText = false;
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
        home: _showOnboarding
            ? OnboardingScreen(
                onComplete: () => setState(() => _showOnboarding = false),
              )
            : HomeShell(
                isDarkMode: _themeMode == ThemeMode.dark,
                onToggleTheme: _toggleTheme,
                isLargeText: _largeText,
                onToggleLargeText: _toggleLargeText,
              ),
      ),
    );
  }
}
