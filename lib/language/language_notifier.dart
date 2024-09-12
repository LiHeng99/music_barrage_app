import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class LanguageNotifier extends ChangeNotifier {
  Locale _locale = ui.PlatformDispatcher.instance.locale;//const Locale('zh'); // 默认语言

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners(); // 通知所有监听者语言已变化
  }
}
