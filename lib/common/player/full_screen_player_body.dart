import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/button/full_screen_player_comment_button.dart';
import 'package:music_barrage_app/common/player/button/full_screen_player_play_button.dart';
import 'package:music_barrage_app/common/player/full_screen_player_image.dart';
import 'package:music_barrage_app/common/player/full_screen_player_slider.dart';

class FullScreenPlayerBody extends StatefulWidget {
  const FullScreenPlayerBody({super.key});

  @override
  State<FullScreenPlayerBody> createState() => _FullScreenPlayerBodyState();
}

class _FullScreenPlayerBodyState extends State<FullScreenPlayerBody> {
  @override
  Widget build(BuildContext context) {
    //播放标志
    return Expanded(
      child: SizedBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //填充
            Expanded(
              child: Container(),
            ),
            const FullScreenPlayerImage(),
            Expanded(
              child: Container(),
            ),
            //评论按钮组
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: SizedBox(
                width: 350,
                child: Column(
                  children: [
                    FullScreenPlayerCommentButton(),
                    FullScreenPlayerSlider(),
                    FullScreenPlayerPlayButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
