import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/custom_drawer.dart';

class BackgroundScaffold extends StatelessWidget {
  final Widget body;

  // final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;

  const BackgroundScaffold({
    Key? key,
    required this.body,
    // this.appBar,
    this.bottomNavigationBar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      // appBar: appBar,
      body: Stack(
        children: [
          Container(
            color: Colors.white,
          ),
          // 背景图片
          // Container(
          //   decoration: BoxDecoration(
          //     image: DecorationImage(
          //       image: AssetImage('assets/images/av.png'), // 这里替换为你的背景图片路径
          //       fit: BoxFit.cover,
          //     ),
          //   ),
          // ),

          // 磨砂玻璃效果
          // BackdropFilter(
          //   filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
          //   child: Container(
          //     color: Colors.black.withOpacity(0.1),
          //   ),
          // ),
          // 页面内容
          body,
        ],
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
