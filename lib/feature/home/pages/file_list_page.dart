import 'dart:io';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/model/music/music.dart';
import 'package:music_barrage_app/common/music_utils/audio_player_util.dart';
import 'package:music_barrage_app/common/player/full_screen_player.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/utils/storage_permission.dart';
import 'package:provider/provider.dart';

class FileListPage extends StatefulWidget {
  final String sourceName; // 音乐源名称
  final String sourcePath; // 本地文件夹地址或云盘地址
  final String sourceType; // 类型：本地、云盘等
  final String? username; // 云盘账户
  final String? password; // 云盘密码

  const FileListPage(
      {super.key,
      required this.sourceName,
      required this.sourcePath,
      required this.sourceType,
      this.username,
      this.password});

  @override
  State<FileListPage> createState() => _FileListPageState();
}

class _FileListPageState extends State<FileListPage> {
  Future<List<FileSystemEntity>>? _filesFuture;

  /// 判断是否为音乐文件
  bool _isMusicFile(String filePath) {
    // 支持的音乐文件扩展名
    final musicExtensions = ['mp3', 'wav', 'aac', 'flac'];
    // 获取文件的扩展名
    String extension = filePath.split('.').last.toLowerCase();
    return musicExtensions.contains(extension);
  }

  @override
  void initState() {
    super.initState();
    // 直接调用 fetchFiles 获取文件列表
    _filesFuture = fetchFiles(widget.sourcePath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Center(
          child: Text(
            widget.sourceName,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        leading: IconButton(
          icon: Icon(
            const IconData(0xe8ef, fontFamily: 'IconFont'),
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
              const IconData(0xe664, fontFamily: 'IconFont'),
              size: 22.0,
              color: Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              // To be implemented
            },
          ),
        ],
      ),
      body: FutureBuilder<List<FileSystemEntity>>(
        future: _filesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('无法加载文件: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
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
                title: Text(file.path.split('/').last),
                onTap: () async {
                  if (isDirectory) {
                    // 请求所有存储权限
                    bool granted = await requestAllStoragePermissions();
                    if (granted) {
                      print("所有存储权限已授予");
                    } else {
                      print("存储权限未授予");
                    }
                    // 如果是文件夹，可以根据需求做进一步操作
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FileListPage(
                          sourceName: file.path,
                          sourcePath: file.path,
                          sourceType: '',
                          // musicSource: _musicSourceList[index],
                        ),
                      ),
                    );
                  } else {
                    // 如果是音乐文件，播放音乐
                    String filePath = file.path;
                    if (_isMusicFile(filePath)) {
                      final playerState =
                          Provider.of<PlayerState>(context, listen: false);
                      final info =
                          await AudioPlayerUtil().getDuration(filePath);
                      playerState.music = Music(
                          title: file.path.split('/').last,
                          artist: '',
                          album: '',
                          genre: '',
                          duration: info.toDouble(),
                          coverImage: '',
                          audioUrl: file.uri.path,
                          lrcUrl: '',
                          progress: 0.0);
                      playerState.play();
                      // 跳转到全屏播放器页面，并传递文件路径
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FullScreenPlayer(),
                        ),
                      );
                    } else {
                      print("该文件不是音乐文件");
                    }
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
