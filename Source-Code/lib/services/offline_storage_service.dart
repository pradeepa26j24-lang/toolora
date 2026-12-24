import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Persists saved tools, personal folders, and learning progress locally
/// as JSON so learners can access them without internet connectivity.
class OfflineStorageService {
  OfflineStorageService({String? customDirectoryPath})
      : _customDirectoryPath = customDirectoryPath;

  final String? _customDirectoryPath;
  static String? _webMemoryFallback;

  static const String _fileName = 'toolora_offline_collections.json';

  Future<Map<String, dynamic>?> readState() async {
    try {
      if (kIsWeb) {
        if (_webMemoryFallback == null) return null;
        return jsonDecode(_webMemoryFallback!) as Map<String, dynamic>;
      }

      final file = _resolveFile();
      if (!await file.exists()) return null;
      final contents = await file.readAsString();
      if (contents.trim().isEmpty) return null;
      return jsonDecode(contents) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> writeState(Map<String, dynamic> state) async {
    try {
      final encoded = jsonEncode(state);
      if (kIsWeb) {
        _webMemoryFallback = encoded;
        return;
      }

      final file = _resolveFile();
      if (!await file.parent.exists()) {
        await file.parent.create(recursive: true);
      }
      await file.writeAsString(encoded, flush: true);
    } catch (_) {
      // Ignore storage errors in restricted test sandboxes.
    }
  }

  File _resolveFile() {
    final baseDir = _customDirectoryPath ?? Directory.systemTemp.path;
    return File('$baseDir${Platform.pathSeparator}toolora_cache${Platform.pathSeparator}$_fileName');
  }
}
