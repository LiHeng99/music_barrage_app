import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/full_screen_player_app_bar.dart';
import 'package:music_barrage_app/common/player/full_screen_player_body.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:provider/provider.dart';

/*
  全屏播放器
 */
class FullScreenPlayer extends StatefulWidget {
  // 自适应全屏播放
  // 自适应底部播放
  const FullScreenPlayer({super.key});

  @override
  State<FullScreenPlayer> createState() => _FullScreenPlayerState();
}

class _FullScreenPlayerState extends State<FullScreenPlayer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //磨砂玻璃
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/av.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
          child: Container(
            color: Colors.black.withOpacity(0.1),
            child: const Padding(
              //上下左右距离
              padding: EdgeInsets.fromLTRB(10, 30, 10, 10),
              child: Column(
                children: [
                  //自定义AppBar
                  FullScreenPlayerAppBar(),
                  FullScreenPlayerBody(),
                  //中间歌词和弹幕
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
