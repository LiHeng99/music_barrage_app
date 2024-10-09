import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:music_barrage_app/common/utils/storage_permission.dart';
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
    pickDirectory();
    // getStoragePermission().then((granted) {
    //   if (granted) {
    //     List<FileSystemEntity> files = await _fetchFiles(widget.musicSource.sourcePath);
    //     setState(() {
    //       _files = files;
    //     });
    //   } else {
    //     checkPermission();
    //     // 没有权限时的处理
    //     setState(() {
    //       _files = Future.error('没有存储访问权限');
    //     });
    //   }
    // });
  }
  Future<void> pickDirectory() async {
    String? directoryPath = await FilePicker.platform.getDirectoryPath();
    if (directoryPath != null) {
      await fetchFiles(directoryPath);
    } else {
      print("No directory selected");
    }
  }

  Future<void> fetchFiles(String path) async {
    if (await Permission.storage.request().isGranted) {
      List<FileSystemEntity> files = await _fetchFiles(path);
      setState(() {
        _files = files; // 更新文件列表
      });
    } else {
      print("Storage permission denied");
    }
  }

  Future<List<FileSystemEntity>> _fetchFiles(String path) async {
    try {
      final directory = Directory(path);
      if (await directory.exists()) {
        print("Directory exists: $path");
        // 使用 list() 获取异步列表并转换为 List<FileSystemEntity>
        return await directory.list().toList(); // 确保返回 Future<List<FileSystemEntity>>
      } else {
        print("Directory does not exist: $path");
        return []; // 返回一个空的列表
      }
    } catch (e) {
      print('Error fetching files: $e');
      return []; // 返回一个空的列表
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Center(
          child: Text(
            widget.musicSource.sourceName,
            style: const TextStyle(fontSize: 16),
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
                  print(isDirectory);
                  if (isDirectory) {
                    // print(isDirectory);
                    // 如果是文件夹，打开新页面展示文件夹内容
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => FileListPage(musicSource: ),
                    //   ),
                    // );
                  } else {
                    // 如果是文件，弹出对话框显示文件信息
                    // showDialog(
                    //   context: context,
                    //   builder: (BuildContext context) {
                    //     return AlertDialog(
                    //       title: const Text('文件详情'),
                    //       content: Text('文件路径: ${file.path}'),
                    //       actions: [
                    //         TextButton(
                    //           onPressed: () => Navigator.pop(context),
                    //           child: const Text('关闭'),
                    //         ),
                    //       ],
                    //     );
                    //   },
                    // );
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
