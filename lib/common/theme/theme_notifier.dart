import 'package:flutter/material.dart';

class ThemeNotifier extends ChangeNotifier {
  bool _isDarkMode = false;

  // 获取当前主题
  bool get isDarkMode => _isDarkMode;
  ThemeData get themeData => _isDarkMode ? ThemeData.dark() : ThemeData.light();

  // 切换主题模式
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners(); // 通知监听者更新
  }
}
