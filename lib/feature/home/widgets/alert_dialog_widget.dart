import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/db/database_helper.dart';
import 'package:music_barrage_app/common/db/music_source_db.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:music_barrage_app/common/widgets/custom_alert_dialog.dart';
import 'package:permission_handler/permission_handler.dart';

class AlertDialogWidget extends StatefulWidget {
  const AlertDialogWidget({super.key});

  @override
  State<AlertDialogWidget> createState() => _AlertDialogWidgetState();
}

class _AlertDialogWidgetState extends State<AlertDialogWidget> {
  List<String> folderPaths = [];
  String? _folderPath;

//showDialog(
//           context: context,
//           builder:
//               (BuildContext context) {
//             return CustomAlertDialog(
//               content:
//               ListView.builder(
//                 itemCount:
//                 _files.length,
//                 itemBuilder:
//                     (context, index) {
//                   print(_files[index]
//                       .path);
//                   return ListTile(
//                       title: Text(
//                         _files[index]
//                             .path,
//                         style: TextStyle(
//                             color: Theme.of(
//                                 context)
//                                 .textTheme
//                                 .titleSmall
//                                 ?.color),
//                       ));
//                 },
//               ),
//             );
//           },
//         );
  Future<void> _pickFolder() async {
    _folderPath = await FilePicker.platform.getDirectoryPath();
    folderPaths.add(_folderPath!);
    var musicSource = MusicSource(
        sourceName: "本地存储", sourcePath: _folderPath!, sourceType: 'local');
    MusicSourceDb.insertMusicSource(musicSource.toMap());
    print("-----------------" + _folderPath! + "-----------------");
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      contentPadding: EdgeInsets.zero,
      // 去掉内边距
      title: Center(
        child: Padding(
          padding: const EdgeInsets.only(right: 0, top: 0, left: 0, bottom: 10),
          child: Text(
            "选择音乐源",
            style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).textTheme.titleSmall?.color),
          ),
        ),
      ),
      // contentPadding: const EdgeInsets.all(16),
      // 设置内边距
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), // 圆角
      ),
      content: SizedBox(
        // height: MediaQuery.of(context).size.width * 0.6, // 高度60%,
        width: MediaQuery.of(context).size.width * 0.6, // 宽度80%
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // 内容靠左
          mainAxisSize: MainAxisSize.min, // 自适应高度
          children: [
            SizedBox(
              width: double.infinity, // InkWell宽度占满
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pop(); // 关闭前一个弹窗
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        contentPadding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10), // 圆角
                        ),
                        content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // 内容靠左
                          mainAxisSize: MainAxisSize.min,
                          // 自适应高度
                          children: [
                            SizedBox(
                              width: double.infinity, // InkWell宽度占满
                              child: InkWell(
                                onTap: () {
                                  Navigator.of(context).pop(); // 关闭前一个弹窗
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        backgroundColor: Theme.of(context)
                                            .scaffoldBackgroundColor,
                                        contentPadding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10), // 圆角
                                        ),
                                        content: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          // 内容靠左
                                          mainAxisSize: MainAxisSize.min,
                                          // 自适应高度
                                          children: [
                                            SizedBox(
                                              width: double.infinity,
                                              // InkWell宽度占满
                                              child: InkWell(
                                                onTap: () {},
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 16,
                                                          top: 10,
                                                          left: 24,
                                                          bottom: 10),
                                                  child: Text(
                                                    "全选",
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color: Theme.of(context)
                                                            .textTheme
                                                            .titleSmall
                                                            ?.color),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: double.infinity,
                                              // InkWell宽度占满
                                              child: InkWell(
                                                onTap: () {
                                                  Navigator.of(context)
                                                      .pop(); // 关闭前一个弹窗
                                                  _pickFolder();
                                                },
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 16,
                                                          top: 10,
                                                          left: 24,
                                                          bottom: 10),
                                                  child: Text(
                                                    "选择特定文件夹",
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color: Theme.of(context)
                                                            .textTheme
                                                            .titleSmall
                                                            ?.color),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(context)
                                                  .pop(); // 关闭弹窗
                                            },
                                            child: Text(
                                              "取消",
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.color),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      right: 16, top: 10, left: 24, bottom: 10),
                                  child: Text(
                                    "Android系统媒体数据库:Android系统媒体数据库生成的数据，受限于Android原生支持的音频格式",
                                    style: TextStyle(
                                        fontSize: 15,
                                        color: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.color),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity, // InkWell宽度占满
                              child: InkWell(
                                onTap: () {},
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      right: 16, top: 10, left: 24, bottom: 10),
                                  child: Text(
                                    "手动选择文件夹:手动选择文件夹，支持Android系统不支持的文件格式，如dsf、mpc、ape等，支持U盘读取。",
                                    style: TextStyle(
                                        fontSize: 15,
                                        color: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.color),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // 关闭弹窗
                            },
                            child: Text(
                              "取消",
                              style: TextStyle(
                                  fontSize: 15,
                                  color: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.color),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                      right: 16, top: 10, left: 24, bottom: 10),
                  child: Text(
                    "本地存储",
                    style: TextStyle(
                        fontSize: 15,
                        color: Theme.of(context).textTheme.titleSmall?.color),
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity, // InkWell宽度占满
              child: InkWell(
                onTap: () {
                  // 处理点击事件
                  print("阿里云盘");
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                      right: 16, top: 10, left: 24, bottom: 10),
                  child: Text(
                    "阿里云盘",
                    style: TextStyle(
                        fontSize: 15,
                        color: Theme.of(context).textTheme.titleSmall?.color),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // 关闭弹窗
          },
          child: Text(
            "取消",
            style: TextStyle(
                fontSize: 15,
                color: Theme.of(context).textTheme.titleSmall?.color),
          ),
        ),
      ],
    );
  }
}
