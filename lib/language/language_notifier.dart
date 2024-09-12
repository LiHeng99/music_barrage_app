import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class LanguageNotifier extends ChangeNotifier {
  Locale _locale = ui.PlatformDispatcher.instance.locale;//const Locale('zh'); // 默认语言
  String _languageType = '';//const Locale('zh'); // 默认语言

  Locale get locale => _locale;
  String get languageType => _languageType;

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    _languageType = getLanguageType();
    notifyListeners(); // 通知所有监听者语言已变化
  }


  String getLanguageType()  {
    if(_locale.languageCode == 'zh'){
      return '中文';
    } else if(_locale.languageCode == 'en'){
      return 'English';
    }else{
      return 'default';
    }
  }
}
