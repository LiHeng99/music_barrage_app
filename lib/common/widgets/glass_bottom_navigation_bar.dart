import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_notifier.dart';
import 'package:music_barrage_app/feature/home/pages/home_page.dart';
import 'package:music_barrage_app/feature/my/pages/my_page.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';
import 'package:provider/provider.dart';

class GlassBottomNavigationBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const GlassBottomNavigationBar(
      {super.key, required this.currentIndex, required this.onTap});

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
      ..add(HomePage())
      ..add(MyPage());
    // ..add(AirplayScreen());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GlassBottomNavigationNotifier>(
      builder: (context, glassBottomNavigationNotifier, child) {
        return Theme(
          data: ThemeData(
            splashColor: Colors.transparent, // 去掉点击时的水波纹效果
            highlightColor: Colors.transparent, // 去掉点击时的高亮效果
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              elevation: 0,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            ),
          ),
          child: BottomNavigationBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(
                  IconData(0xe604, fontFamily: 'IconFont'),
                  size: 22.0,
                ),
                label: '推荐',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  IconData(0xe699, fontFamily: 'IconFont'),
                  size: 25.0,
                ),
                label: '乐库',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  IconData(0xe78b, fontFamily: 'IconFont'),
                  size: 23.0,
                ),
                label: '个人',
              ),
            ],
            currentIndex: widget.currentIndex,
            selectedItemColor: Coloors.customColor,
            unselectedItemColor: Theme.of(context).iconTheme.color,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            iconSize: 24.0,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            enableFeedback: false,
            // 取消点击反馈
            onTap: widget.onTap,
            // splashColor: Colors.transparent,
            // 去掉点击时的水波纹效果
            // highlightColor: Colors.transparent, // 去掉点击时的高亮效果
          ),
        );
      },
    );
  }
}
