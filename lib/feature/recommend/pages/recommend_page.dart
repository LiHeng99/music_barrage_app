import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/common/widgets/background_scaffold.dart';
import 'package:music_barrage_app/common/widgets/custom_drawer.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_bar.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_notifier.dart';
import 'package:music_barrage_app/feature/recommend/widgets/horizontal_image_list.dart';
import 'package:music_barrage_app/feature/recommend/widgets/vertical_list.dart';
import 'package:music_barrage_app/models/file_info.dart';
import 'package:music_barrage_app/utils/time_utils.dart';
import 'package:provider/provider.dart';

class RecommendPage extends StatefulWidget {
  const RecommendPage({super.key});

  @override
  State<RecommendPage> createState() => _RecommendPageState();
}

class _RecommendPageState extends State<RecommendPage> {
  @override
  Widget build(BuildContext context) {
    final glassBottomNavigationNotifier =
        Provider.of<GlassBottomNavigationNotifier>(context);
    // glassBottomNavigationNotifier.openBottom();
    // log("RecommendPage 打印isShow", error: glassBottomNavigationNotifier.isShow);
    return Scaffold(
      backgroundColor: Coloors.white,
      drawer: const CustomDrawer(),
      // body: BackgroundScaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 0, right: 0, top: 30, bottom: 30),
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  Builder(
                    builder: (BuildContext context) {
                      return IconButton(
                        icon: const Icon(
                          IconData(0xe630, fontFamily: 'IconFont'),
                          size: 25.0,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          Scaffold.of(context).openDrawer(); // 确保在正确的上下文中调用
                        },
                      );
                    },
                  ),
                  const SizedBox(width: 5), // 按钮和输入框之间的间距
                  Expanded(
                    flex: 6,
                    child: Center(
                      child: TextField(
                        textAlign: TextAlign.center, // 将文本内容居中
                        decoration: InputDecoration(
                          hintText: '搜索内容',
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.8),
                          // 输入框背景颜色
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5), // 按钮和输入框之间的间距
                  IconButton(
                    icon: const Icon(
                      IconData(0xe609, fontFamily: 'IconFont'),
                      // 使用图标的 Unicode 编码
                      size: 25.0,
                      color: Colors.black87,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('听歌识曲')),
                      );
                    },
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 15, top: 0, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        TimeUtils.getTimeOfDay(),
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          fontSize: 20.0,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        '开启沉浸模式',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 14.0,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 15, top: 0, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: HorizontalImageList(
                        FileInfo().getTestData(),
                      ),
                    )
                  ],
                ),
              ),
              const Padding(
                padding:
                    EdgeInsets.only(left: 15, right: 15, top: 0, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: const Text(
                        '根据你的喜欢推荐歌曲',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontSize: 14.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 15, top: 0, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: VerticalList(
                        FileInfo().getTestData(),
                      ),
                    )
                  ],
                ),
              ),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      glassBottomNavigationNotifier.closeBottom();
                    },
                    child: Text('Close'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      glassBottomNavigationNotifier.openBottom();
                    },
                    child: Text('Show'),
                  ),
                ],
              ),

              // VerticalList(FileInfo().getTestData())
              // Button to toggle the visibility of BottomNavigationBar
              // ElevatedButton(
              //   onPressed: () {
              //     glassBottomNavigationNotifier.toggleShow();
              //   },
              //   child: Text('Toggle BottomNavigationBar'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
