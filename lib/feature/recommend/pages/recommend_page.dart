import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/feature/login/pages/login_page.dart';
import 'package:music_barrage_app/feature/recommend/widgets/horizontal_image_list.dart';
import 'package:music_barrage_app/feature/recommend/widgets/vertical_list.dart';
import 'package:music_barrage_app/models/file_info.dart';
import 'package:music_barrage_app/utils/time_utils.dart';

class RecommendPage extends StatefulWidget {
  const RecommendPage({super.key});

  @override
  State<RecommendPage> createState() => _RecommendPageState();
}

class _RecommendPageState extends State<RecommendPage> {
  //欢迎词
  final welcomeByTime = TimeUtils.getTimeOfDay();

  //开启沉浸模式
  final welcomeRight = '开启沉浸模式';
  final likeByRecommend = '根据你的喜欢推荐歌曲';

  @override
  Widget build(BuildContext context) {
    // 获取当前主题的背景颜色
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 0, right: 0, top: 15, bottom: 0),
        child: SingleChildScrollView(
          // 包裹整个内容以处理溢出问题
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 15, top: 0, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        welcomeByTime,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Theme.of(context).textTheme.titleSmall?.color,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        welcomeRight,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Theme.of(context).textTheme.titleSmall?.color,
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
                child: HorizontalImageList(
                  FileInfo().getTestData(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 15, top: 0, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        likeByRecommend,
                        textAlign: TextAlign.left,
                        style: const TextStyle(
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
                child: SizedBox(
                  // 这里用 Expanded 之前的代替
                  height: 400, // 根据需要设置高度
                  child: VerticalList(
                    FileInfo().getTestData(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
