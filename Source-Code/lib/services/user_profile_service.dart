import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfileService extends ChangeNotifier {
  UserProfileService._();

  static final UserProfileService instance = UserProfileService._();

  static const String _keyIsLoggedIn = 'toolora_is_logged_in';
  static const String _keyName = 'toolora_user_name';
  static const String _keyEmail = 'toolora_user_email';
  static const String _keyBio = 'toolora_user_bio';
  static const String _keyDarkMode = 'toolora_dark_mode';
  static const String _keyNotifications = 'toolora_notifications';

  bool _isLoggedIn = false;
  String _name = 'Toolora Explorer';
  String _email = 'explorer@toolora.app';
  String _bio = 'Heritage Craft Enthusiast';
  ThemeMode _themeMode = ThemeMode.system;
  bool _notificationsEnabled = true;

  bool get isLoggedIn => _isLoggedIn;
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

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isLoggedIn = prefs.getBool(_keyIsLoggedIn) ?? false;
      _name = prefs.getString(_keyName) ?? 'Toolora Explorer';
      _email = prefs.getString(_keyEmail) ?? 'explorer@toolora.app';
      _bio = prefs.getString(_keyBio) ?? 'Heritage Craft Enthusiast';
      final dark = prefs.getBool(_keyDarkMode);
      if (dark != null) {
        _themeMode = dark ? ThemeMode.dark : ThemeMode.light;
      }
      _notificationsEnabled = prefs.getBool(_keyNotifications) ?? true;
      notifyListeners();
    } catch (_) {
      // Ignore storage errors in environments without platform channels.
    }
  }

  Future<void> saveLoginSession({
    required String email,
    String? name,
  }) async {
    _isLoggedIn = true;
    if (email.trim().isNotEmpty) {
      _email = email.trim();
    }
    if (name != null && name.trim().isNotEmpty) {
      _name = name.trim();
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyIsLoggedIn, true);
      await prefs.setString(_keyEmail, _email);
      await prefs.setString(_keyName, _name);
    } catch (_) {}
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyIsLoggedIn, false);
    } catch (_) {}
  }

  Future<void> updateProfile({
    String? name,
    String? email,
    String? bio,
  }) async {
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
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyName, _name);
      await prefs.setString(_keyEmail, _email);
      await prefs.setString(_keyBio, _bio);
    } catch (_) {}
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyDarkMode, mode == ThemeMode.dark);
    } catch (_) {}
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    if (_notificationsEnabled == enabled) return;
    _notificationsEnabled = enabled;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyNotifications, enabled);
    } catch (_) {}
  }

  void resetForTest() {
    _isLoggedIn = false;
    _name = 'Toolora Explorer';
    _email = 'explorer@toolora.app';
    _bio = 'Heritage Craft Enthusiast';
    _themeMode = ThemeMode.system;
    _notificationsEnabled = true;
    notifyListeners();
  }
}
