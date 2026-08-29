import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  //stores whether the application is currently using dark mode
  bool _isDark = false;
  bool get isDark => _isDark;

  //allows other parts of the application to check the current theme
  ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.light,
    ),
    useMaterial3: true,
  );

  //defines the application's Dark Mode theme.
  ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
  );

  //changes to light mode and dark mode
  void toggleTheme(bool value) {
    _isDark = value;
    notifyListeners();
  }
}
