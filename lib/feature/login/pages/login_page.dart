import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage> {
  // @override
  // void initState() {
  //   super.initState();
  //   // 模拟加载过程，3秒后跳转到主页面
  //   Future.delayed(const Duration(seconds: 3), () {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => const CustomPage()),
  //     );
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade50.withOpacity(1), Colors.white],
            stops: const [0.0, 1.0],
            // Adjust the stops to control the color spread
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            //文字
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.topRight,
                padding:
                    EdgeInsets.only(top: 50, bottom: 0, left: 0, right: 30),
                // Optional padding for spacing
                child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CustomPage()),
                      );
                    },
                    child: Text('立即体验')),
              ),
            ),
            //图标
            Expanded(
              child: Container(),
            ),
            //登录框
            Expanded(
              child: Container(),
            ),
          ],
        ),
      ),
    );

    //   SizedBox(
    //   width: double.infinity, // 宽度填充屏幕
    //   height: double.infinity, // 高度填充屏幕
    //   child: Image.network(
    //     'http://182.92.157.51:9000/apps/images/7d2f410791315d12a5d6931441cb940.jpg',
    //     fit: BoxFit.cover, // 保持图片比例填充
    //   ),
    // );
  }
}
