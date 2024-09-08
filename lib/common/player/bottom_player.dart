import 'dart:developer';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/full_screen_player.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:provider/provider.dart';

class BottomPlayer extends StatefulWidget {
  //显示隐藏
  final bool? bottomPlayerVisibility;

  //放大缩小
  final bool? bottomPlayerScale;

  //上一曲
  final VoidCallback? onPrevious;

  //播放暂停
  final VoidCallback? onPlay;

  //下一曲
  final VoidCallback? onNext;

  const BottomPlayer(
      {super.key,
      this.bottomPlayerVisibility,
      this.bottomPlayerScale,
      this.onPrevious,
      this.onPlay,
      this.onNext});

  @override
  State<BottomPlayer> createState() => _BottomPlayerState();
}

class _BottomPlayerState extends State<BottomPlayer> {
  @override
  Widget build(BuildContext context) {
    //播放标志
    final playerState = Provider.of<PlayerState>(context);
    //播放完成回调
    void _onAudioComplete() {
      playerState.onAudioComplete(() {
        playerState.next();
      });
    }

    _onAudioComplete();
    return GestureDetector(
      // onTap: () {
      //   // 打开全屏播放器
      //   // Navigator.push(
      //   //   context,
      //   //   MaterialPageRoute(builder: (context) => const FullScreenPlayer()),
      //   // );
      // },

      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const FullScreenPlayer(),
            transitionDuration: const Duration(milliseconds: 300),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              final offsetAnimation = Tween<Offset>(
                begin: const Offset(0.0, 1.0),
                end: Offset.zero,
              ).animate(animation);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 0, bottom: 0, left: 0, right: 0),
        child: Expanded(
          child: Container(
            height: 50,
            color: Colors.white.withOpacity(0.1), // 半透明黑色背景，透明度为 50%
            // color: Colors.white,
            //点击事件
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 磨砂玻璃效果
                  // BackdropFilter(
                  //   filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  //   child: Container(
                  //     color: Colors.black.withOpacity(0.1),
                  //   ),
                  // ),
                  //图片
                  const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: ClipOval(
                      child: Image(
                        image: AssetImage("assets/images/av.png"),
                      ),
                    ),
                  ),
                  //歌曲信息
                  Text(
                    playerState.music.title,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const Expanded(
                    child: Text(""),
                  ),

                  //上一曲
                  IconButton(
                    onPressed: () {
                      playerState.previous();
                    },
                    icon: const Icon(Icons.skip_previous),
                  ),
                  IconButton(
                    icon: playerState.isPlaying
                        ? const Icon(
                            Icons.pause,
                          )
                        : const Icon(
                            Icons.play_arrow,
                          ),
                    onPressed: () {
                      playerState.isPlaying
                          ? playerState.pause()
                          : playerState.play().then((value) => {
                                if (value == 0)
                                  {
                                    log("播放失败"),
                                  }
                              });
                    },
                  ),
                  IconButton(
                    onPressed: () {
                      //下一曲
                      playerState.next();
                    },
                    icon: const Icon(Icons.skip_next),
                  ),
                ]),
          ),
        ),
      ),
    );
  }
}
