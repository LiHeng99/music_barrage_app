import 'package:flutter/material.dart';
import 'package:music_barrage_app/models/app_music.dart';

class HorizontalImageList extends StatelessWidget {
  final List<AppMusic> appMusicList;

  // 使用位置参数
  const HorizontalImageList(this.appMusicList, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200, // 指定 ListView 的高度
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // 横向滚动
        itemCount: appMusicList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('点击了图片 $index')),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2), // 图片间距
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10), // 圆角效果
                child: Image.network(
                  appMusicList[index].coverImage!,
                  width: 140, // 图片宽度
                  height: 200, // 图片高度
                  fit: BoxFit.cover, // 保持图片比例填充
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
