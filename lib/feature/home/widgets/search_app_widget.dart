import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';

class SearchAppWidget {
  searchPageAppbar(BuildContext context, String title,
      {VoidCallback? onPressed}) {
    return Text('text');
    // return AppBar(
    //   //去掉阴影
    //   elevation: 0,
    //   //去掉底色蓝色
    //   backgroundColor: Coloors.backgroudLight,
    //   leading: IconButton(
    //     onPressed: () {
    //       // Navigator.pop(context);
    //     },
    //     icon: const Icon(
    //       Icons.menu,
    //       color: Coloors.black,
    //     ),
    //   ),
    //   //搜索框
    //   title: TextField(
    //     textAlign: TextAlign.center,
    //     decoration: InputDecoration(
    //       hintText: title,
    //       border: InputBorder.none,
    //     ),
    //   ),
    //
    //   actions: [
    //     PopupMenuButton<String>(
    //       offset: const Offset(0, 50),
    //       icon: const Icon(
    //         Icons.add,
    //         color: Coloors.black,
    //       ),
    //       onSelected: (String value) {
    //         if (value == 'local') {
    //           // 处理添加本地音乐的逻辑
    //           log('添加本地音乐');
    //           onPressed!();
    //         } else if (value == 'network') {
    //           // 处理添加网络音乐的逻辑
    //         }
    //       },
    //       itemBuilder: (BuildContext context) => [
    //         const PopupMenuItem<String>(
    //           value: 'local',
    //           child: Text('添加本地音乐'),
    //         ),
    //         const PopupMenuItem<String>(
    //           value: 'network',
    //           child: Text('添加网络音乐'),
    //         ),
    //       ],
    //     ),
    //   ],
    // );
  }
}
