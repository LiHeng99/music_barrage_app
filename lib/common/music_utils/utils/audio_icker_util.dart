import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
// import 'package:flutter_ffmpeg/flutter_ffmpeg.dart';
// import 'package:flutter_ffmpeg/media_information.dart';
import 'package:music_barrage_app/common/model/music/music.dart';
import 'package:music_barrage_app/common/music_utils/audioPlayerMb.dart';
import 'package:music_barrage_app/common/music_utils/audio_player_util.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AudioPickerUtil {
  static Future<Music?> pickAudioFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: false,
    );

    if (result != null && result.files.isNotEmpty) {
      Music music = Music(
        title: result.files.single.name,
        artist: '无',
        album: '无',
        genre: '无',
        duration: 0,
        coverImage: 'cover_image_1.jpg',
        audioUrl: result.files.single.path!,
        lrcUrl: '无',
        progress: 0,
      );
      String filePath = result.files.single.path!;
      await saveAudioFilePath(filePath);

      // final FlutterFFprobe flutterFFprobe = FlutterFFprobe();

      try {
        final info = await AudioPlayerUtil().getDuration(filePath);
        music.duration = info.toDouble();
        // log("时长 ==> ${music.duration.toString()}");
      } catch (e) {
        log('Error getting audio duration: $e');
      }

      return music;
    }

    return null;
  }

  static Future<void> saveAudioFilePath(String filePath) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('audioFilePath', filePath);
  }

  static Future<String?> getSavedAudioFilePath() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('audioFilePath');
  }

  //扫描本地音乐文件
  static Future<List<Music>> scanLocalMusic() async {
    List<Music> musicList = [];
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: true,
    );

    if (result != null && result.files.isNotEmpty) {
      for (var file in result.files) {
        Music music = Music(
          title: file.name,
          artist: '无',
          album: '无',
          genre: '无',
          duration: 0,
          coverImage: 'cover_image_1.jpg',
          audioUrl: file.path!,
          lrcUrl: '无',
          progress: 0,
        );
        musicList.add(music);
      }
    }

    return musicList;
  }
}
