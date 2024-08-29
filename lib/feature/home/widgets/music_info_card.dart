import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/db/database_helper.dart';
import 'package:music_barrage_app/common/model/music/music.dart';
import 'package:music_barrage_app/common/music_utils/audioPlayerMb.dart';
import 'package:music_barrage_app/common/player/full_screen_player.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:provider/provider.dart';

class MusicInfoCard extends StatefulWidget {
  final Music? music;
  final VoidCallback delete;

  const MusicInfoCard({super.key, this.music, required this.delete});

  @override
  State<MusicInfoCard> createState() => _MusicInfoCardState();
}

class _MusicInfoCardState extends State<MusicInfoCard> {
  @override
  Widget build(BuildContext context) {
    //播放标志
    final playerState = Provider.of<PlayerState>(context);
    return GestureDetector(
      onTap: () {
        if (playerState.music != null) {
          // log("playerState.music:${playerState.music!.toMap().toString()}");
          // log("widget.music:${widget.music!.toMap().toString()}");
          // log("真假:${playerState.music!.title != widget.music!.title}");
          //判断是否是同一首歌
          if (playerState.music.title != widget.music!.title) {
            //不是同一首歌
            playerState.music = widget.music!;

            playerState.play();
            log("播放新曲：, ${playerState.music.title}");
          } else {
            //是同一首歌
            if (playerState.isPlaying) {
              playerState.pause();
            } else {
              playerState.play();
            }
          }
        }
        playerState.play();
        playerState.music = widget.music!;

        // 打开全屏播放器
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const FullScreenPlayer()),
        );
      },
      child: Card(
          child: ListTile(
        leading: const Image(
            image: AssetImage(
                "assets/images/av.png")), //const Icon(Icons.music_note),
        title: Text(widget.music!.title),
        subtitle: Text(widget.music!.album),
        //分享和删除
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: widget.delete,
            ),
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () {},
            ),
          ],
        ),
      )),
    );
  }
}
