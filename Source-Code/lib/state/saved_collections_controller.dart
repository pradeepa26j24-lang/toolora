import 'package:flutter/material.dart';

import '../data/seed_learning_materials.dart';
import '../data/seed_tools.dart';
import '../models/craft_category.dart';
import '../models/tool_item.dart';
import '../services/offline_storage_service.dart';

/// A user-created or default personal folder for organizing saved tools.
class SavedFolder {
  SavedFolder({
    required this.id,
    required this.name,
    this.isDefault = false,
    Set<String>? toolIds,
  }) : toolIds = toolIds ?? <String>{};

  final String id;
  final String name;
  final bool isDefault;
  final Set<String> toolIds;
}

/// Manages bookmarked tools and personal folders across the app.
class SavedCollectionsController extends ChangeNotifier {
  SavedCollectionsController({OfflineStorageService? storage})
      : _storage = storage,
        _folders = [
          SavedFolder(id: 'favorites', name: 'Favorites', isDefault: true),
          SavedFolder(id: 'research', name: 'Craft Research', isDefault: true),
        ];

  final OfflineStorageService? _storage;
  final Set<String> _bookmarkedIds = <String>{};
  final List<SavedFolder> _folders;
  final List<String> _recentlyViewedIds = <String>[];
  static const int _maxRecentItems = 10;
  int _bestQuizScore = 0;
  int _lastQuizScore = 0;
  int _quizzesTaken = 0;
  final Set<String> _exploredToolIds = <String>{};
  final Set<String> _completedArticleIds = <String>{};
  final List<String> _compareToolIds = <String>[];
  static const int _maxCompareItems = 4;
  final Set<CraftCategory> _selectedInterests = <CraftCategory>{};

  int get lastQuizScore => _lastQuizScore;
  int get quizzesTaken => _quizzesTaken;
  int get exploredToolsCount => _exploredToolIds.length;
  int get totalToolsCount => kSeedTools.length;
  int get completedArticlesCount => _completedArticleIds.length;
  int get totalArticlesCount => kSeedLearningMaterials.length;

  double get learningProgressRatio {
    final total = totalToolsCount + totalArticlesCount;
    if (total == 0) return 0;
    return (exploredToolsCount + completedArticlesCount) / total;
  }

  void recordArticleRead(String articleId) {
    if (_completedArticleIds.add(articleId)) {
      notifyListeners();
    }
  }

  Set<CraftCategory> get selectedInterests =>
      Set.unmodifiable(_selectedInterests);

  bool hasInterest(CraftCategory category) =>
      _selectedInterests.contains(category);

  void toggleInterest(CraftCategory category) {
    if (_selectedInterests.contains(category)) {
      _selectedInterests.remove(category);
    } else {
      _selectedInterests.add(category);
    }
    notifyListeners();
  }

  void setInterests(Set<CraftCategory> interests) {
    _selectedInterests
      ..clear()
      ..addAll(interests);
    notifyListeners();
  }

  int get bestQuizScore => _bestQuizScore;

  List<ToolItem> get compareTools {
    final byId = {for (final tool in kSeedTools) tool.id: tool};
    return _compareToolIds
        .map((id) => byId[id])
        .whereType<ToolItem>()
        .toList();
  }

  bool isInCompare(String toolId) => _compareToolIds.contains(toolId);

  void toggleCompare(String toolId) {
    if (_compareToolIds.contains(toolId)) {
      _compareToolIds.remove(toolId);
    } else if (_compareToolIds.length < _maxCompareItems) {
      _compareToolIds.add(toolId);
    }
    notifyListeners();
  }

  void ensureCompareDefaults(List<String> defaultIds) {
    if (_compareToolIds.isNotEmpty) return;
    for (final id in defaultIds.take(_maxCompareItems)) {
      _compareToolIds.add(id);
    }
  }

  void clearCompare() {
    if (_compareToolIds.isEmpty) return;
    _compareToolIds.clear();
    notifyListeners();
  }

  void recordQuizScore(int score) {
    _quizzesTaken++;
    _lastQuizScore = score;
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
    }
    notifyListeners();
  }

  List<SavedFolder> get folders => List.unmodifiable(_folders);

  List<ToolItem> get bookmarkedTools =>
      kSeedTools.where((tool) => _bookmarkedIds.contains(tool.id)).toList();

  List<ToolItem> get recentlyViewedTools {
    final byId = {for (final tool in kSeedTools) tool.id: tool};
    return _recentlyViewedIds
        .map((id) => byId[id])
        .whereType<ToolItem>()
        .toList();
  }

  void recordViewed(String toolId) {
    _exploredToolIds.add(toolId);
    if (_recentlyViewedIds.isNotEmpty && _recentlyViewedIds.first == toolId) {
      notifyListeners();
      return;
    }
    _recentlyViewedIds.remove(toolId);
    _recentlyViewedIds.insert(0, toolId);
    if (_recentlyViewedIds.length > _maxRecentItems) {
      _recentlyViewedIds.removeRange(_maxRecentItems, _recentlyViewedIds.length);
    }
    notifyListeners();
  }

  void clearRecentlyViewed() {
    if (_recentlyViewedIds.isEmpty) return;
    _recentlyViewedIds.clear();
    notifyListeners();
  }

  bool isBookmarked(String toolId) => _bookmarkedIds.contains(toolId);

  void toggleBookmark(String toolId) {
    if (_bookmarkedIds.contains(toolId)) {
      _bookmarkedIds.remove(toolId);
      for (final folder in _folders) {
        folder.toolIds.remove(toolId);
      }
    } else {
      _bookmarkedIds.add(toolId);
    }
    notifyListeners();
  }

  void ensureBookmarked(String toolId) {
    if (_bookmarkedIds.add(toolId)) {
      notifyListeners();
    }
  }

  bool isToolInFolder(String folderId, String toolId) {
    final folder = _folders.where((f) => f.id == folderId).firstOrNull;
    return folder?.toolIds.contains(toolId) ?? false;
  }

  void toggleToolInFolder(String folderId, String toolId) {
    final folder = _folders.where((f) => f.id == folderId).firstOrNull;
    if (folder == null) return;

    if (folder.toolIds.contains(toolId)) {
      folder.toolIds.remove(toolId);
    } else {
      _bookmarkedIds.add(toolId);
      folder.toolIds.add(toolId);
    }
    notifyListeners();
  }

  List<ToolItem> toolsInFolder(String? folderId) {
    if (folderId == null) {
      return bookmarkedTools;
    }
    final folder = _folders.where((f) => f.id == folderId).firstOrNull;
    if (folder == null) return const [];
    return kSeedTools
        .where(
          (tool) =>
              _bookmarkedIds.contains(tool.id) &&
              folder.toolIds.contains(tool.id),
        )
        .toList();
  }

  SavedFolder? createFolder(String rawName) {
    final name = rawName.trim();
    if (name.isEmpty) return null;

    final id = 'folder-${DateTime.now().microsecondsSinceEpoch}';
    final folder = SavedFolder(id: id, name: name);
    _folders.add(folder);
    notifyListeners();
    return folder;
  }

  void deleteFolder(String folderId) {
    _folders.removeWhere((f) => f.id == folderId && !f.isDefault);
    notifyListeners();
  }
  bool _offlineSynced = true;
  bool get isOfflineSynced => _offlineSynced;

  Future<void> loadOfflineState() async {
    final storage = _storage;
    if (storage == null) return;
    final data = await storage.readState();
    if (data != null) {
      loadFromJson(data);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'bookmarkedIds': _bookmarkedIds.toList(),
      'recentlyViewedIds': _recentlyViewedIds,
      'bestQuizScore': _bestQuizScore,
      'lastQuizScore': _lastQuizScore,
      'quizzesTaken': _quizzesTaken,
      'exploredToolIds': _exploredToolIds.toList(),
      'completedArticleIds': _completedArticleIds.toList(),
      'compareToolIds': _compareToolIds,
      'selectedInterests': _selectedInterests.map((e) => e.id).toList(),
      'folders': _folders
          .map(
            (f) => {
              'id': f.id,
              'name': f.name,
              'isDefault': f.isDefault,
              'toolIds': f.toolIds.toList(),
            },
          )
          .toList(),
    };
  }

  void loadFromJson(Map<String, dynamic> json) {
    _bookmarkedIds
      ..clear()
      ..addAll(List<String>.from(json['bookmarkedIds'] as List? ?? const []));
    _recentlyViewedIds
      ..clear()
      ..addAll(
          List<String>.from(json['recentlyViewedIds'] as List? ?? const []));
    _bestQuizScore = json['bestQuizScore'] as int? ?? 0;
    _lastQuizScore = json['lastQuizScore'] as int? ?? 0;
    _quizzesTaken = json['quizzesTaken'] as int? ?? 0;
    _exploredToolIds
      ..clear()
      ..addAll(List<String>.from(json['exploredToolIds'] as List? ?? const []));
    _completedArticleIds
      ..clear()
      ..addAll(
          List<String>.from(json['completedArticleIds'] as List? ?? const []));
    _compareToolIds
      ..clear()
      ..addAll(List<String>.from(json['compareToolIds'] as List? ?? const []));

    final interestIds =
        List<String>.from(json['selectedInterests'] as List? ?? const []);
    _selectedInterests
      ..clear()
      ..addAll(
        CraftCategory.values.where((c) => interestIds.contains(c.id)),
      );

    final rawFolders = json['folders'] as List?;
    if (rawFolders != null && rawFolders.isNotEmpty) {
      _folders
        ..clear()
        ..addAll(
          rawFolders.whereType<Map<String, dynamic>>().map(
                (item) => SavedFolder(
                  id: item['id'] as String,
                  name: item['name'] as String,
                  isDefault: item['isDefault'] as bool? ?? false,
                  toolIds: Set<String>.from(
                    item['toolIds'] as List? ?? const [],
                  ),
                ),
              ),
        );
    }

    _offlineSynced = true;
    notifyListeners();
  }

  void _persist() {
    _offlineSynced = true;
    _storage?.writeState(toJson());
  }

  @override
  void notifyListeners() {
    _persist();
    super.notifyListeners();
  }
}

/// InheritedNotifier providing [SavedCollectionsController] to descendants.
class SavedCollectionsScope extends InheritedNotifier<SavedCollectionsController> {
  const SavedCollectionsScope({
    super.key,
    required SavedCollectionsController controller,
    required super.child,
  }) : super(notifier: controller);

  static SavedCollectionsController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<SavedCollectionsScope>()
        ?.notifier;
  }

  static SavedCollectionsController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'No SavedCollectionsScope found in context');
    return controller!;
  }
}
