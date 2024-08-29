import 'dart:developer';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/db/database_helper.dart';
import 'package:music_barrage_app/common/model/music/music.dart';
import 'package:music_barrage_app/common/music_utils/utils/audio_icker_util.dart';
import 'package:music_barrage_app/common/player/bottom_player.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/widgets/background_scaffold.dart';
import 'package:music_barrage_app/feature/home/widgets/music_info_card.dart';
import 'package:music_barrage_app/feature/home/widgets/search_app_bar_widget.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

late Music music;

List<Music> musicList = [];

class _SearchPageState extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  //弹窗方法封装
  void showAlertDialog(BuildContext context) {
    var pickAudioFile = AudioPickerUtil.pickAudioFile();
    // var pickAudioFile = AudioPickerUtil.pickAudioFile();
    pickAudioFile.then((value) {
      music = value!;
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("选择音乐"),
            content: Text("选择的音乐是：${music.title}"),
            actions: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text("取消"),
                    ),
                  ),
                  //靠右
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: TextButton(
                      onPressed: () {
                        //将音乐添加到数据库
                        DatabaseHelper.instance.insertMusic(music.toMap());
                        // getAllMusic();
                        setState(() {
                          musicList.add(music);
                        });
                        Navigator.of(context).pop();
                      },
                      child: const Text("确定"),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      );
    });
  }

  //获取所有音乐数据
  void getAllMusic() {
    var allMusic = DatabaseHelper.instance.getAllMusic();
    allMusic.then((value) {
      setState(() {
        musicList = value;
      });
    });
  }

  //删除音乐
  void deleteMusic(Music music) {
    var allMusic = DatabaseHelper.instance.deleteMusic(music.title);
    allMusic.then((value) {
      if (value == 1) {
        setState(() {
          getAllMusic();
        });
      }
    });
  }

  late AnimationController _controller;
  // late Animation<double> _rotationAnimation;
  // late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );
    _animation =
        Tween(begin: const Offset(0.0, 1.0), end: const Offset(0.0, 0.0))
            .animate(_controller);
    // _animation.drive(Tween<Offset>(
    //                   begin: const Offset(0.0, 1.0), // 控制从底部划出的起始位置
    //                   end: const Offset(0.0, 0.0), // 控制从底部划出的结束位置
    //                 )),
    getAllMusic();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //播放标志
    final playerState = Provider.of<PlayerState>(context);
    playerState.musicList = [];
    playerState.musicList = musicList;
    log("musicList:${musicList.length}");
    return BackgroundScaffold(
      // appBar: AppBar(
      //   // title: const Text('我的'),
      // ),
      //磨砂玻璃
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("assets/images/av.png"),
        //     fit: BoxFit.cover,
        //   ),
        // ),
        // child: BackdropFilter(
        //   filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        //   child: Container(
            color: Colors.black.withOpacity(0.1),
            child: Padding(
              //上下左右距离
              padding: const EdgeInsets.fromLTRB(10, 30, 10, 10),
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SearchAppBarWidget(
                    onPressed: () {
                      showAlertDialog(context);
                      setState(() {
                        playerState.musicList = musicList;
                      });
                    },
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: playerState.musicList.length,
                      itemBuilder: (context, index) {
                        return MusicInfoCard(
                          music: playerState.musicList[index],
                          delete: () {
                            //删除的是当前播放曲目 后 切换到下一曲
                            //否则无变化
                            log("删除 ${playerState.isPlaying}");
                            if (playerState.isPlaying) {
                              if (playerState.music.title ==
                                  playerState.musicList[index].title) {
                                playerState.next();
                              }
                            }
                            deleteMusic(musicList[index]);
                          },
                          // music: musicList[index],
                        );
                      },
                    ),
                  ),
                  //底部播放器
                  Padding(
                    padding: const EdgeInsets.only(bottom: 60.0),
                    child: SlideTransition(
                      //控制从底部划出的动画
                      position: _animation,
                      child: Offstage(
                        offstage: playerState.music.audioUrl == '', //,
                        child: const BottomPlayer(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        // ),
      // ),
    );
  }
}
  // position: _animation.drive(Tween<Offset>(
  //   begin: const Offset(0.0, 1.0),  // 控制从底部划出的起始位置
  //   end: const Offset(0.0, 0.0),  // 控制从底部划出的结束位置
  // )),