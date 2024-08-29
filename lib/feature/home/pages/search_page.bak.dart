// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:developer';
// import 'dart:ui';

// import 'package:flutter/material.dart';
// import 'package:music_barrage_app/common/db/database_helper.dart';

// import 'package:music_barrage_app/common/model/music/music.dart';
// import 'package:music_barrage_app/common/music_utils/utils/audio_icker_util.dart';
// import 'package:music_barrage_app/common/player/bottom_player.dart';
// import 'package:music_barrage_app/common/player/full_screen_player.dart';
// import 'package:music_barrage_app/common/player/player_state.dart';
// import 'package:music_barrage_app/feature/home/widgets/music_info_card.dart';
// import 'package:music_barrage_app/feature/home/widgets/search_app_widget.dart';
// import 'package:provider/provider.dart';

// double progress = 0.1;
// // //进度条颜色
// // final Color? progressColor;
// // //进度条背景颜色
// // final Color? progressBackgroundColor;
// // //进度条高度
// // final double? progressHeight;
// // //进度条圆角
// // final double? progressRadius;
// // //进度条内边距
// // final EdgeInsetsGeometry? progressPadding;
// // //进度条外边距
// // final EdgeInsetsGeometry? progressMargin;
// //进度条是否显示
// bool progressVisibility = false;

// class SearchPageBak extends StatefulWidget {
//   final Key? key;

//   const SearchPage({this.key}) : super(key: key);

//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }

// class _SearchPageState extends State<SearchPage> {
//   // late Music music;
//   late List<Music> musicList = [];

//   //获取所有音乐数据
//   void getAllMusic() {
//     var allMusic = DatabaseHelper.instance.getAllMusic();
//     allMusic.then((value) {
//       setState(() {
//         musicList = value;
//       });
//     });
//   }

//   // getAllMusic();
//   // playerState.musicList = musicList;
//   //初始化调用一次
//   @override
//   void initState() {
//     // TODO: implement initState
//     getAllMusic();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     //播放标志
//     final playerState = Provider.of<PlayerState>(context);
//     log("数据");
//     playerState.musicList = [];
//     playerState.musicList = musicList;

//     return Scaffold(
//       appBar: SearchAppWidget().searchPageAppbar(
//         context,
//         "Search",
//         onPressed: () {
//           late Music music;
//           var pickAudioFile = AudioPickerUtil.pickAudioFile();
//           // var pickAudioFile = AudioPickerUtil.pickAudioFile();
//           pickAudioFile.then((value) {
//             music = value!;
//             //弹窗
//             showDialog(
//               context: context,
//               builder: (context) {
//                 return AlertDialog(
//                   title: const Text("选择音乐"),
//                   content: Text("选择的音乐是：${music.title}"),
//                   actions: [
//                     Row(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(left: 20.0),
//                           child: TextButton(
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                             child: const Text("取消"),
//                           ),
//                         ),
//                         //靠右
//                         const Spacer(),
//                         Padding(
//                           padding: const EdgeInsets.only(right: 20.0),
//                           child: TextButton(
//                             onPressed: () {
//                               //将音乐添加到数据库
//                               DatabaseHelper.instance
//                                   .insertMusic(music.toMap());
//                               Navigator.of(context).pop();
//                               setState(() {
//                                 musicList.add(music);
//                               });
//                             },
//                             child: const Text("确定"),
//                           ),
//                         ),
//                       ],
//                     )
//                   ],
//                 );
//               },
//             );
//           });
//         },
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView.builder(
//                 itemBuilder: (context, index) {
//                   //卡片
//                   return MusicInfoCard(
//                     music: playerState.musicList[index],
//                     delete: () {
//                       //删除的是当前播放曲目 后 切换到下一曲
//                       //否则无变化
//                       if (playerState.isPlaying) {
//                         if (playerState.music.title ==
//                             playerState.musicList[index].title) {
//                           playerState.next();
//                         }
//                       } else {
//                         playerState.next();
//                         playerState.stop();
//                       }
//                       log("删除的是当前播放曲目${playerState.musicList[index].title} 后 切换到下一曲");
//                       DatabaseHelper.instance
//                           .deleteMusic(playerState.musicList[index].title);

//                       getAllMusic();
//                       setState(() {
//                         playerState.musicList = musicList;
//                       });
//                     },
//                     // music: musicList[index],
//                   );
//                 },
//                 itemCount: playerState.musicList.length,
//                 // itemCount: musicList.length,
//               ),
//             ),
//           ],
//         ),
//       ),
//       //底部
//       //控制BottomAppBar显示或者隐藏
//       bottomNavigationBar: Offstage(
//         offstage: playerState.music.audioUrl == '', //,
//         child: const BottomAppBar(
//           // child: FullScreenPlayer(),
//           child: BottomPlayer(),
//         ),
//       ),

// //       SlideTransition(
// //   position: _animation.drive(Tween<Offset>(
// //     begin: const Offset(0.0, 1.0),  // 控制从底部划出的起始位置
// //     end: const Offset(0.0, 0.0),  // 控制从底部划出的结束位置
// //   )),
// //   child: Offstage(
// //     offstage: playerState.music.audioUrl == '',
// //     child: BottomAppBar(
// //       child: BottomPlayer(),
// //     ),
// //   ),
// // ),
//     );
//   }
// }
