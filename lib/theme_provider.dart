import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _username = "Pengguna";

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  String get username => _username;

  static const String themeKey = 'theme_key';
  static const String nameKey = 'name_key';

  ThemeProvider() {
    _loadSettings();
  }

  // Load semua setting
  void _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(themeKey) ?? false;
    final savedName = prefs.getString(nameKey) ?? "Pengguna";

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    _username = savedName;

    notifyListeners();
  }

  // Toggle tema
  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(themeKey, isOn);
  }

  // Simpan nama user
  void saveName(String name) async {
    _username = name;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(nameKey, name);
  }
}
