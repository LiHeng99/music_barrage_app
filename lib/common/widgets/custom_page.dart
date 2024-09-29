import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/bottom_player.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/common/widgets/custom_drawer.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_bar.dart';
import 'package:music_barrage_app/feature/home/pages/home_page.dart';
import 'package:music_barrage_app/feature/home/widgets/home_app_bar_widget.dart';
import 'package:music_barrage_app/feature/my/pages/my_page.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';
import 'package:music_barrage_app/feature/recommend/widgets/recommend_app_bar_widget.dart';

class CustomPage extends StatefulWidget {
  const CustomPage({super.key});

  @override
  State<CustomPage> createState() => _CustomPageState();
}

class _CustomPageState extends State<CustomPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    log("打开页面 $index");
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> list = [];
  List<Widget> appBarList = [];

  @override
  void initState() {
    list
      ..add(const RecommendPage())
      ..add(const HomePage())
      ..add(const MyPage());

    appBarList
      ..add(const RecommendAppBarWidget())
      ..add(const HomeAppBarWidget())
      ..add(const RecommendAppBarWidget());
    super.initState();
  }

  @override
  Widget build(context) {
    // 获取当前主题的背景颜色
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    return Scaffold(
      backgroundColor: backgroundColor,
      // backgroundColor: Coloors.white,
      drawer: const CustomDrawer(),
      body: Container(
        padding: EdgeInsets.zero, // 将 body 的 padding 设为 0
        child: Stack(children: [
          list[_selectedIndex],
          // 半透明的音乐播放器组件
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              // margin: const EdgeInsets.only(top: 0, bottom: 0, left: 12, right: 12),
              height: 60,
              color: backgroundColor.withOpacity(0.95), // 半透明背景色
              child: const BottomPlayer(), // 替换为您的音乐播放器组件
            ),
          ),
        ]),
      ),
      appBar: appBarList[_selectedIndex] as PreferredSizeWidget,
      // 使用 RecommendAppBarWidget 作为 AppBar,
      bottomNavigationBar: GlassBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
