import 'dart:ui';
import 'package:flutter/material.dart';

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
    return Theme(
      data: ThemeData(
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          // 设置较小的高度
          elevation: 0, // 去掉阴影
          backgroundColor: Colors.white, // 背景透明
        ),
      ),
      child: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(
              IconData(0xe78c, fontFamily: 'IconFont'), // 使用图标的 Unicode 编码
              size: 25.0,
              // color: Colors.black54,
            ),
            label: '', // 添加标签
          ),
          BottomNavigationBarItem(
            icon: Icon(
              IconData(0xe604, fontFamily: 'IconFont'), // 使用图标的 Unicode 编码
              size: 22.0,
              // color: Colors.black54,
            ),
            label: '', // 添加标签
          ),
          BottomNavigationBarItem(
            icon: Icon(
              IconData(0xe78b, fontFamily: 'IconFont'), // 使用图标的 Unicode 编码
              size: 22.0,
              // color: Colors.black54,
            ),
            label: '', // 添加标签
          ),
        ],
        currentIndex: currentIndex,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        iconSize: 24.0, // 自定义图标大小
        type: BottomNavigationBarType.fixed, // 禁用动画效果
        elevation: 0,
        enableFeedback: false,
        onTap: onTap,
      ),
    );
  }
}
