import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:provider/provider.dart';

class FullScreenPlayerAppBar extends StatefulWidget {
  const FullScreenPlayerAppBar({
    super.key,
  });

  @override
  State<FullScreenPlayerAppBar> createState() => _FullScreenPlayerAppBarState();
}

class _FullScreenPlayerAppBarState extends State<FullScreenPlayerAppBar> {
  @override
  Widget build(BuildContext context) {
    //播放标志
    final playerState = Provider.of<PlayerState>(context);
    return Row(
      //返回按钮
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_downward),
        ),
        Expanded(child: Container()),
        //中间显示歌曲名字和歌手名字
        Column(
          children: [
            Center(
              child: Text(
                playerState.music.title,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            Center(
              child: Text(
                playerState.music.album,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
        Expanded(child: Container()),
        //分享按钮
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.more_vert),
        ),
      ],
    );
  }
}
