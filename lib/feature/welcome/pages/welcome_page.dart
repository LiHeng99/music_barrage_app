import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/custom_elevated_button.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {

  @override
  void initState() {
    super.initState();
    // 模拟加载过程，3秒后跳转到主页面
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const RecommendPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // appBar: AppBar(
        //   title: const Text('WelcomePage'),
        // ),
        body: Column(
      children: [
        Expanded(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 200, horizontal: 20),
                child: Center(
                  child: Text(
                    'Welcome Music Barrage App',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              CustomElevatedButton(
                text: 'AGREE AND CONTINUE',
                onPressed: () {},
              )
            ],
          ),
        ),
      ],
    ));
  }
}
