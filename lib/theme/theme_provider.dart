import 'package:flutter/material.dart';
import 'package:notes_application/theme/theme.dart';

class ThemeProvider with ChangeNotifier {
  // initially theme is light mode
  ThemeData _themeData = lightMode;

  // getter method to access the theme from other parts of the code
  ThemeData get themeData => _themeData;

  // getter method to see if we are in dark mode or not
  bool get isDarkMode => _themeData == darkMode;

// setter method to set the new theme
  set themeData(ThemeData theme) {
    _themeData = theme;
    notifyListeners();
  }

// toggle between light and dark mode
  void toggleTheme() {
    if (_themeData == lightMode) {
      _themeData = darkMode;
    } else {
      _themeData = lightMode;
    }
    notifyListeners();
  }
}
