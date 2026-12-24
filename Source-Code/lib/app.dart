import 'package:flutter/material.dart';

import 'screens/home_shell.dart';
import 'state/saved_collections_controller.dart';
import 'theme/app_theme.dart';

/// Root widget for the Toolora application.
class TooloraApp extends StatefulWidget {
  const TooloraApp({super.key});

  @override
  State<TooloraApp> createState() => _TooloraAppState();
}

class _TooloraAppState extends State<TooloraApp> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _largeText = false;
  final SavedCollectionsController _savedController =
      SavedCollectionsController();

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
        home: HomeShell(
          isDarkMode: _themeMode == ThemeMode.dark,
          onToggleTheme: _toggleTheme,
          isLargeText: _largeText,
          onToggleLargeText: _toggleLargeText,
        ),
      ),
    );
  }
}
