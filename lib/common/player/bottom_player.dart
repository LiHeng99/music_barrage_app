import 'dart:developer';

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
      child: Container(
        height: 60,
        color: Colors.white,
        //点击事件
        child: Row(children: [
          //图片
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Image(image: AssetImage("assets/images/av.png")),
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
    );
  }
}
