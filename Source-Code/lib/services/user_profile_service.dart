import 'package:material_ui/material_ui.dart';

class UserProfileService extends ChangeNotifier {
  UserProfileService._();

  static final UserProfileService instance = UserProfileService._();

  String _name = 'Toolora Explorer';
  String _email = 'explorer@toolora.app';
  String _bio = 'Heritage Craft Enthusiast';
  ThemeMode _themeMode = ThemeMode.system;
  bool _notificationsEnabled = true;

  String get name => _name;
  String get email => _email;
  String get bio => _bio;
  ThemeMode get themeMode => _themeMode;
  bool get notificationsEnabled => _notificationsEnabled;

  String get initials {
    final parts = _name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'T';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void updateProfile({
    String? name,
    String? email,
    String? bio,
  }) {
    if (name != null && name.trim().isNotEmpty) {
      _name = name.trim();
    }
    if (email != null && email.trim().isNotEmpty) {
      _email = email.trim();
    }
    if (bio != null && bio.trim().isNotEmpty) {
      _bio = bio.trim();
    }
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setNotificationsEnabled(bool enabled) {
    if (_notificationsEnabled == enabled) return;
    _notificationsEnabled = enabled;
    notifyListeners();
  }

  void resetForTest() {
    _name = 'Toolora Explorer';
    _email = 'explorer@toolora.app';
    _bio = 'Heritage Craft Enthusiast';
    _themeMode = ThemeMode.system;
    _notificationsEnabled = true;
    notifyListeners();
  }
}
