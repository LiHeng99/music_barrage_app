import 'package:flutter/material.dart';
import 'package:music_barrage_app/feature/recommend/widgets/horizontal_image_list.dart';
import 'package:music_barrage_app/feature/recommend/widgets/vertical_list.dart';
import 'package:music_barrage_app/http/recommend_api.dart';
import 'package:music_barrage_app/models/app_music.dart';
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
  late List<AppMusic> recommendList = [];

  @override
  void initState() {
    super.initState();
    // 调用接口
    getRecommendList();
  }

  Future<void> getRecommendList() async {
    try {
      recommendList = await RecommendApi.getRecommendList(3);
      // 更新状态以刷新 UI
      setState(() {});
    } catch (e) {
      print('Error fetching recommendations: $e');
      // 处理错误
    }
  }

  @override
  Widget build(BuildContext context) {
    // 获取当前主题的背景颜色
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 0),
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
                child: HorizontalImageList(recommendList
                    // FileInfo().getTestData(),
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
                  height: 300, // 根据需要设置高度
                  child: VerticalList(
                    FileInfo().getTestData(),
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 0),
                child: Image.network(
                  'http://182.92.157.51:9000/apps/images/7d2f410791315d12a5d6931441cb940.jpg',
                  fit: BoxFit.cover, // 保持图片比例填充
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
