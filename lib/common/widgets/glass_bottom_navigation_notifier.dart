
import 'dart:developer';

import 'package:flutter/foundation.dart';

class GlassBottomNavigationNotifier extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;
  void switchSelectedIndex(int i){
    _selectedIndex = i;
    notifyListeners();
    log("切换到页面 ==> $i");
  }
}
