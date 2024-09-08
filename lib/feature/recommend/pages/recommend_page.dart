import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_bar.dart';
import 'package:music_barrage_app/feature/recommend/widgets/horizontal_image_list.dart';
import 'package:music_barrage_app/feature/recommend/widgets/recommend_app_bar_widget.dart';
import 'package:music_barrage_app/feature/recommend/widgets/vertical_list.dart';
import 'package:music_barrage_app/models/file_info.dart';
import 'package:music_barrage_app/utils/time_utils.dart';

class RecommendPage extends StatefulWidget {
  const RecommendPage({super.key});

  @override
  State<RecommendPage> createState() => _RecommendPageState();
}

class _RecommendPageState extends State<RecommendPage> {
  @override
  Widget build(BuildContext context) {
    // drawer: const CustomDrawer(),
    return Scaffold(
      appBar: AppBar(
        title: const RecommendAppBarWidget(),
      ), // 使用 RecommendAppBarWidget 作为 AppBar
      body: Padding(
        padding: const EdgeInsets.only(left: 0, right: 0, top: 30, bottom: 30),
        child: Center(
          child: Expanded(
            child: Column(
              children: [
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
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: GlassBottomNavigationBar(),
    );
  }
}
