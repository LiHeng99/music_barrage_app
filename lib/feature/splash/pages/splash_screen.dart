import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';
import 'package:music_barrage_app/feature/login/pages/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 模拟加载过程，3秒后跳转到主页面
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CustomPage()),
      );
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
