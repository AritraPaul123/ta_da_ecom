import 'package:flutter/material.dart';

import '../data/services/local_storage.dart';

class ThemeProvider extends ChangeNotifier {
  final LocalStorage localStorage;

  bool _isDarkMode = false;

  ThemeProvider(this.localStorage);

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    localStorage.saveThemePreference(_isDarkMode);
    notifyListeners();
  }

  void loadThemePreference() {
    _isDarkMode = localStorage.getThemePreference();
    notifyListeners();
  }
}
