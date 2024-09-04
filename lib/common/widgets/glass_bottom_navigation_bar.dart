import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_notifier.dart';
import 'package:music_barrage_app/feature/home/pages/search_page.dart';
import 'package:music_barrage_app/feature/my/pages/my_page.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';
import 'package:provider/provider.dart';

class GlassBottomNavigationBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const GlassBottomNavigationBar({super.key, required this.currentIndex, required this.onTap});
  @override
  _GlassBottomNavigationBarState createState() =>
      _GlassBottomNavigationBarState();
}

class _GlassBottomNavigationBarState extends State<GlassBottomNavigationBar> {

  List<Widget> list = [];

  @override
  void initState() {
    list
      ..add(RecommendPage())
      ..add(RecommendPage())
      ..add(SearchPage())
      ..add(MyPage());
    // ..add(AirplayScreen());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GlassBottomNavigationNotifier>(
      builder: (context, glassBottomNavigationNotifier, child) {
        // glassBottomNavigationNotifier.closeBottom();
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
            currentIndex: widget.currentIndex,
            selectedItemColor: Colors.red,
            unselectedItemColor: Colors.black54,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            iconSize: 24.0,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            enableFeedback: false,
            onTap: widget.onTap,
          ),
        );
      },
    );
  }
}
