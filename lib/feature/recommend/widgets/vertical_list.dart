import 'package:flutter/material.dart';
import 'package:music_barrage_app/models/file_info.dart';

class VerticalList extends StatelessWidget {
  final List<FileInfo> fileInfoList;

  // 使用位置参数
  const VerticalList(this.fileInfoList, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400, // 指定 ListView 的高度
      child: ListView.builder(
        scrollDirection: Axis.vertical, // 横向滚动
        itemCount: fileInfoList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('点击了图片 $index')),
              );
            },
            child: Container(
              height: 50.0,
              // 设置高度
              width: double.infinity,
              // 设置宽度为 100%
              // margin: EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
              // padding: EdgeInsets.all(10.0),
              // 内边距
              decoration: BoxDecoration(
                color: Colors.white, // 背景颜色
                borderRadius: BorderRadius.zero, // 设置为零以创建矩形卡片
                // boxShadow: [
                //   BoxShadow(
                //     // color: Colors.grey.withOpacity(0.5),
                //     // spreadRadius: 1,
                //     // blurRadius: 5,
                //     // offset: Offset(0, 3), // 阴影偏移
                //   ),
                // ],
              ),
              child: Container(
                color: Colors.greenAccent,
                child: Row(
                  children: [
                    ClipRRect(
                      // borderRadius: BorderRadius.circular(10), // 圆角效果
                      child: Image.network(
                        fileInfoList[index].url,
                        width: 40, // 图片宽度
                        height: 40, // 图片高度
                        fit: BoxFit.cover, // 保持图片比例填充
                      ),
                    ),
                    const SizedBox(width: 5), // 按钮和输入框之间的间距
                    Column(
                      children: [
                        Container(
                            color: Colors.amber,
                            child: Text(fileInfoList[index].fileName)),
                        Container(
                          color: Colors.blue,
                          child: const Row(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Icon(
                                  IconData(0xe60f, fontFamily: 'IconFont'), // ❤
                                  size: 20.0,
                                  color: Colors.red,
                                ),
                              ),
                              Text('用户'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          IconData(0xe717, fontFamily: 'IconFont'),
                          // 使用图标的 Unicode 编码
                          size: 20.0,
                          color: Colors.black45,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              // margin: const EdgeInsets.symmetric(horizontal: 2), // 图片间距
              // child: Text(fileInfoList[index].fileName)
              // ClipRRect(
              //   // borderRadius: BorderRadius.circular(10), // 圆角效果
              //   child: Image.network(
              //     fileInfoList[index].url,
              //     width: 20, // 图片宽度
              //     height: 30, // 图片高度
              //     fit: BoxFit.cover, // 保持图片比例填充
              //   ),
              // ),
            ),
          );
        },
      ),
    );
  }
}
