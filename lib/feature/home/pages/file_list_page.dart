import 'dart:io';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:permission_handler/permission_handler.dart';

class FileListPage extends StatefulWidget {
  final MusicSource musicSource;

  const FileListPage({super.key, required this.musicSource});

  @override
  State<FileListPage> createState() => _FileListPageState();
}

class _FileListPageState extends State<FileListPage> {
  late Future<List<FileSystemEntity>> _files;

  @override
  void initState() {
    super.initState();
    _requestPermission().then((granted) {
      if (granted) {
        _files = _fetchFiles(widget.musicSource.sourcePath);
      } else {
        // 没有权限时的处理
        setState(() {
          _files = Future.error('没有存储访问权限');
        });
      }
    });
  }

  Future<bool> _requestPermission() async {
    // 检查并请求存储权限
    if (Platform.isAndroid) {
      // 针对 Android 13 及以上版本
      if (await Permission.storage.isDenied) {
        // 请求 READ_EXTERNAL_STORAGE 权限
        var status = await Permission.storage.request();
        if (status.isGranted) return true;
      }

      // 针对 Android 13
      if (await Permission.photos.isDenied ||
          await Permission.videos.isDenied ||
          await Permission.audio.isDenied) {
        var statuses = await [
          Permission.photos,
          Permission.videos,
          Permission.audio,
        ].request();

        if (statuses[Permission.photos]!.isGranted &&
            statuses[Permission.videos]!.isGranted &&
            statuses[Permission.audio]!.isGranted) {
          return true;
        }
      }
    } else {
      // 对于 iOS 或其他平台，可以根据需要添加权限请求
      return true;
    }
    return false;
  }

  Future<List<FileSystemEntity>> _fetchFiles(String path) async {
    final directory = Directory(path);
    return directory.listSync(); // 列出目录下的文件和文件夹
  }

  // @override
  // void initState() {
  //   super.initState();
  //   _files = _fetchFiles(widget.musicSource.sourcePath);
  // }
  //
  // Future<List<FileSystemEntity>> _fetchFiles(String path) async {
  //
  //
  //   final directory = Directory(path);
  //   return directory.listSync(); // 列出目录下的文件和文件夹
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Center(
          child: Text(
            widget.musicSource.sourceName,
            style: TextStyle(fontSize: 16),
          ),
        ),
        leading: IconButton(
          icon: Icon(
            const IconData(0xe8ef, fontFamily: 'IconFont'), //
            size: 22.0,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              const IconData(0xe664, fontFamily: 'IconFont'), //
              size: 22.0,
              color: Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              // showDialog(
              //   context: context,
              //   builder: (BuildContext context) {
              //     return const AlertDialogWidget();
              //   },
              // );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<FileSystemEntity>>(
        future: _files,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // 加载进度指示器
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            // 错误提示
            return Center(child: Text('无法加载文件: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            // 文件列表为空的提示
            return const Center(child: Text('没有文件'));
          }

          // 显示文件列表
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              FileSystemEntity file = snapshot.data![index];
              bool isDirectory = FileSystemEntity.isDirectorySync(file.path);

              return ListTile(
                leading: Icon(
                  isDirectory ? Icons.folder : Icons.insert_drive_file,
                  color: isDirectory ? Colors.blue : Colors.grey,
                ),
                title: Text(file.path.split('/').last), // 只显示文件名
                onTap: () {
                  if (isDirectory) {
                    // 如果是文件夹，打开新页面展示文件夹内容
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => FileListPage(musicSource: ),
                    //   ),
                    // );
                  } else {
                    // 如果是文件，弹出对话框显示文件信息
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('文件详情'),
                          content: Text('文件路径: ${file.path}'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('关闭'),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
