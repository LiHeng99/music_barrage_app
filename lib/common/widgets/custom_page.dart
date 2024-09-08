import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/common/widgets/custom_drawer.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_bar.dart';
import 'package:music_barrage_app/feature/home/pages/search_page.dart';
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

  @override
  void initState() {
    list
      ..add(const RecommendPage())
      ..add(const SearchPage())
      ..add(const MyPage());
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
        child: list[_selectedIndex],
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: backgroundColor,
        // title: const Text('小娄宝贝'),
        // toolbarHeight: 100,
        // titleSpacing: 0, // 去掉左右的间距
        title: const RecommendAppBarWidget(),
      ),
      // 使用 RecommendAppBarWidget 作为 AppBar,
      bottomNavigationBar: GlassBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
