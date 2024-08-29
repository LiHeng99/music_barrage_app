import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:provider/provider.dart';

class SearchAppBarWidget extends StatefulWidget {
  // 弹框事件
  final VoidCallback? onPressed;

  const SearchAppBarWidget({
    super.key,
    this.onPressed,
  });

  @override
  State<SearchAppBarWidget> createState() => _SearchAppBarWidgetState();
}

class _SearchAppBarWidgetState extends State<SearchAppBarWidget> {
  @override
  Widget build(BuildContext context) {
    //播放标志
    final playerState = Provider.of<PlayerState>(context);
    return Row(
      //返回按钮
      children: [
        IconButton(
          onPressed: () {
            // Navigator.pop(context);
          },
          icon: const Icon(Icons.menu),
        ),
        Expanded(child: Container()),
        //中间显示歌曲名字和歌手名字
        // TextField(
        //   textAlign: TextAlign.center,
        //   decoration: InputDecoration(
        //     hintText: "搜索",
        //     border: InputBorder.none,
        //   ),
        // ),
        const Column(
          children: [
            Text("搜索"),
          ],
        ),
        Expanded(child: Container()),
        //分享按钮
        PopupMenuButton<String>(
          offset: const Offset(0, 50),
          icon: const Icon(
            Icons.add,
            color: Coloors.black,
          ),
          onSelected: (String value) {
            if (value == 'local') {
              // 处理添加本地音乐的逻辑
              log('添加本地音乐');
              widget.onPressed!();
            } else if (value == 'network') {
              // 处理添加网络音乐的逻辑
            }
          },
          itemBuilder: (BuildContext context) => [
            const PopupMenuItem<String>(
              value: 'local',
              child: Text('添加本地音乐'),
            ),
            const PopupMenuItem<String>(
              value: 'network',
              child: Text('添加网络音乐'),
            ),
          ],
        ),
      ],
    );
  }
}
