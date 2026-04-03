import 'package:flutter/material.dart';

class AppController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  int _bottomNavIndex = 0;

  ThemeMode get themeMode => _themeMode;
  int get bottomNavIndex => _bottomNavIndex;

  void setBottomNav(int index) {
    _bottomNavIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
