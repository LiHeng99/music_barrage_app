import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_notifier.dart';
import 'package:provider/provider.dart';

class GlassBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const GlassBottomNavigationBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<GlassBottomNavigationNotifier>(
      builder: (context, glassBottomNavigationNotifier, child) {
        // glassBottomNavigationNotifier.closeBottom();
        log("isShow: ${glassBottomNavigationNotifier.isShow}");
        if (glassBottomNavigationNotifier.isShow) {
          return Theme(
            data: ThemeData(
              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                elevation: 0,
                backgroundColor: Colors.white,
              ),
            ),
            child: BottomNavigationBar(
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(
                    IconData(0xe604, fontFamily: 'IconFont'),
                    size: 22.0,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    IconData(0xe699, fontFamily: 'IconFont'),
                    size: 25.0,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    IconData(0xe78b, fontFamily: 'IconFont'),
                    size: 23.0,
                  ),
                  label: '',
                ),
              ],
              currentIndex: currentIndex,
              selectedItemColor: Colors.red,
              unselectedItemColor: Colors.black54,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              iconSize: 24.0,
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              enableFeedback: false,
              onTap: onTap,
            ),
          );
        } else {
          return const SizedBox.shrink(); // 返回空组件，不显示任何内容
        }
      },
    );
  }
}
