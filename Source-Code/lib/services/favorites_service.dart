import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/data/traditional_tools_data.dart';
import '../models/traditional_tool.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();
  static const String _storageKey = 'toolora_favorite_tool_ids';

  final Set<String> _favoriteIds = <String>{};
  bool _loaded = false;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  List<TraditionalTool> get favoriteTools => TraditionalToolsData.tools
      .where((tool) => _favoriteIds.contains(tool.id))
      .toList(growable: false);

  bool isFavorite(String toolId) => _favoriteIds.contains(toolId);

  Future<void> load() async {
    if (_loaded) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final ids = prefs.getStringList(_storageKey) ?? const <String>[];
      _favoriteIds
        ..clear()
        ..addAll(ids);
      _loaded = true;
      notifyListeners();
    } catch (_) {
      _loaded = true;
    }
  }

  Future<void> toggleFavorite(String toolId) async {
    if (_favoriteIds.contains(toolId)) {
      _favoriteIds.remove(toolId);
    } else {
      _favoriteIds.add(toolId);
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_storageKey, _favoriteIds.toList());
    } catch (_) {
      // Ignore storage errors in environments without platform channels.
    }
  }

  Future<void> clearAll() async {
    if (_favoriteIds.isEmpty) return;
    _favoriteIds.clear();
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_storageKey);
    } catch (_) {
      // Ignore storage errors in environments without platform channels.
    }
  }

  @visibleForTesting
  void clearForTest() {
    _favoriteIds.clear();
    _loaded = false;
    notifyListeners();
  }
}
