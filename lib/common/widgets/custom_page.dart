import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/common/widgets/custom_drawer.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_bar.dart';
import 'package:music_barrage_app/feature/home/pages/search_page.dart';
import 'package:music_barrage_app/feature/my/pages/my_page.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';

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
    return Scaffold(
      backgroundColor: Coloors.white,
      drawer: const CustomDrawer(),
      body: list[_selectedIndex],
      bottomNavigationBar: GlassBottomNavigationBar(
          currentIndex: _selectedIndex, onTap: _onItemTapped),
    );
  }
}
