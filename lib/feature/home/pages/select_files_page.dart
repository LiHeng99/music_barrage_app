import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/db/music_source_db.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/feature/home/pages/file_list_page.dart';
import 'package:music_barrage_app/feature/home/widgets/alert_dialog_widget.dart';

class SelectFilesPage extends StatefulWidget {
  const SelectFilesPage({super.key});

  @override
  State<SelectFilesPage> createState() => _SelectFilesPageState();
}

class _SelectFilesPageState extends State<SelectFilesPage> {
  List<MusicSource> _musicSourceList = [];

  @override
  void initState() {
    super.initState();
    _loadMusicSources(); // 调用异步加载方法
  }

  Future<void> _loadMusicSources() async {
    // 异步加载音乐源列表
    _musicSourceList = await MusicSourceDb.getMusicSourceList();
    setState(() {}); // 更新状态以重建 UI
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: const Center(
          child: Text(
            "歌曲源",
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
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return const AlertDialogWidget();
                },
              ).then((value) {
                // 这里写关闭对话框后的操作
                _loadMusicSources(); // 执行你想要的函数
                setState(() {}); // 更新状态以重建 UI
              });

            },
          ),
        ],
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: _musicSourceList.isEmpty
          ? const Center(child: Text('没有音乐源可显示'))
          : ListView.builder(
              itemCount: _musicSourceList.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {
                    print(_musicSourceList.length);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FileListPage(
                          sourceName: _musicSourceList[index].sourceName,
                          sourcePath: _musicSourceList[index].sourcePath,
                          sourceType: _musicSourceList[index].sourceType,
                          // musicSource: _musicSourceList[index],
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(
                        right: 10, top: 10, left: 20, bottom: 10),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20), // 圆角效果,
                          child: Container(
                            height: 40,
                            width: 40,
                            color: Coloors.customColor,
                            child: const Icon(
                              IconData(0xe675, fontFamily: 'IconFont'),
                              size: 25.0,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                              right: 10, top: 0, left: 0, bottom: 0),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            // 确保内容靠左显示
                            crossAxisAlignment: CrossAxisAlignment.start,
                            // 也可以添加这个属性来确保子组件靠左
                            children: [
                              Text(
                                _musicSourceList[index].sourceName,
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.color),
                              ),
                              Text(
                                _musicSourceList[index].sourcePath,
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.color),
                              ),
                            ],
                          ),
                        ),
                        //刷新
                        Padding(
                          padding: const EdgeInsets.only(
                              bottom: 0, top: 0, left: 0, right: 0),
                          child: IconButton(
                            icon: const Icon(
                              IconData(0xe691, fontFamily: 'IconFont'),
                              size: 22.0,
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('刷新')),
                              );
                            },
                          ),
                        ),
                        //删除
                        Padding(
                          padding: const EdgeInsets.only(
                              bottom: 0, top: 0, left: 0, right: 0),
                          child: IconButton(
                            icon: const Icon(
                              IconData(0xe666, fontFamily: 'IconFont'),
                              size: 22.0,
                            ),
                            onPressed: () {
                              MusicSourceDb.deleteMusicSource(_musicSourceList[index].id!);
                              _loadMusicSources();
                              // setState(() {}); // 更新状态以重建 UI
                              // ScaffoldMessenger.of(context).showSnackBar(
                              //   const SnackBar(content: Text('删除成功')),
                              // );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
                // return ListTile(
                //   minVerticalPadding: 0, // 去掉上下边距
                //   contentPadding: EdgeInsets.zero, // 去掉左右边距
                //   title:
                // );
              },
            ),
    );
  }
}
