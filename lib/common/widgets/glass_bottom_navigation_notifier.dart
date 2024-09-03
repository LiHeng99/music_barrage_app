
import 'dart:developer';

import 'package:flutter/foundation.dart';

class GlassBottomNavigationNotifier extends ChangeNotifier {
  bool _isShow = true;

  bool get isShow => _isShow;

  void closeBottom() {
    _isShow = false;
    notifyListeners();
    log("关闭啊");
  }

  void openBottom() {
    _isShow = true;
    notifyListeners();
    log("打开啊");
  }
}
