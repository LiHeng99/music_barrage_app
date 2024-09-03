import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_notifier.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   // 模拟加载过程，3秒后跳转到主页面
  //   Future.delayed(const Duration(seconds: 2), () {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => const RecommendPage()),
  //     );
  //   });
  // }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 将状态更新逻辑放在这里，但注意不要直接触发 notifyListeners()
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final glassBottomNavigationNotifier = Provider.of<GlassBottomNavigationNotifier>(context, listen: false);
      // glassBottomNavigationNotifier.closeBottom(); // 确保状态更新发生在构建之后
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // 宽度填充屏幕
      height: double.infinity, // 高度填充屏幕
      child: Image.network(
        'http://182.92.157.51:9000/apps/images/7d2f410791315d12a5d6931441cb940.jpg',
        fit: BoxFit.cover, // 保持图片比例填充
      ),
    );
  }
}


// Scaffold
// (
// backgroundColor: Colors.white,
// body: Center(
// child: Column(
// mainAxisAlignment: MainAxisAlignment.center,
// children: <Widget>[
// // 这里放置你的Logo或其他内容
// // Image.asset('assets/logo.png', height: 100),
// const SizedBox(height: 20),
// const CircularProgressIndicator(), // 可选，表示加载状态
// ],
// )
// ,
// )
// ,
// );