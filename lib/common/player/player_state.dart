import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/db/database_helper.dart';

// import 'package:flutter_ffmpeg/log.dart';
import 'package:music_barrage_app/common/model/music/music.dart';
import 'package:music_barrage_app/common/music_utils/audioPlayerMb.dart';

class PlayerState extends ChangeNotifier {
  //播放标志
  bool _isPlaying = false;

  //音乐
  Music? _music;
  List<Music>? _musicList;

  bool get isPlaying => _isPlaying;

  set music(Music music) => _music = music;

  set musicList(List<Music> musicList) => _musicList = musicList;

  Music get music {
    if (_music != null) {
      return _music!;
    } else {
      return Music.init();
    }
  }

  List<Music> get musicList {
    if (_musicList != null) {
      return _musicList!;
    } else {
      return [];
    }
  }

  Future<int> play() async {
    // log("play ==> ${_music!.audioUrl}");
    // AudioPlayerMb().seekTo(seconds);
    if (_isPlaying) {
      //已经有个音乐在播放了
      AudioPlayerMb().stopAudio();
      _isPlaying = false;
      notifyListeners();
    }
    _isPlaying = true;
    if (_music == null) {
      return 0; //播放失败
    }
    String decodedPath = Uri.decodeFull(_music!.audioUrl);
    final res = AudioPlayerMb().playAudio(decodedPath);
    notifyListeners();
    res.then((value) => {log(value.toString())});
    return res;
  }

  //暂停
  void pause() {
    _isPlaying = false;
    AudioPlayerMb().pauseAudio();
    notifyListeners();
  }

  //停止播放
  void stop() {
    _isPlaying = false;
    AudioPlayerMb().stopAudio();
    notifyListeners();
  }

  //上一曲
  void previous() {
    // stop();
    int index = 0;
    for (var i = 0; i < musicList.length; i++) {
      if (_music!.title == musicList[i].title) {
        index = i;
      }
    }
    if (index == 0) {
      _music = musicList[musicList.length - 1];
    } else {
      _music = musicList[index - 1];
    }
    _isPlaying = true;
    AudioPlayerMb().playAudio(_music!.audioUrl);
    notifyListeners();
  }

  //下一曲
  void next() {
    // stop();
    int index = musicList.length - 1;
    for (var i = 0; i < musicList.length; i++) {
      if (_music!.title == musicList[i].title) {
        index = i;
      }
    }
    if (index == musicList.length - 1) {
      _music = musicList[0];
    } else {
      _music = musicList[index + 1];
    }
    _isPlaying = true;
    AudioPlayerMb().playAudio(_music!.audioUrl);
    notifyListeners();
  }

  // 删除的是当前播放曲目
  void delete() async {
    int index = musicList.length - 1;
    for (var i = 0; i < musicList.length; i++) {
      if (_music!.title == musicList[i].title) {
        index = i;
      }
    }
    // log("当前曲目index ==> $index");
    if (index == musicList.length - 1) {
      _music = musicList[0];
    } else {
      _music = musicList[index + 1];
    }
    // log("下一曲_music ==> ${_music!.title}");
    _isPlaying = true;
    AudioPlayerMb().playAudio(_music!.audioUrl);
    notifyListeners();
  }

  // 拖动进度
  void seekTo(int seconds) {
    AudioPlayerMb().seekTo(seconds);
    log("seekTo ==> $seconds");
    AudioPlayerMb().playAudio(_music!.audioUrl);
    // AudioPlayerMb().playAudio(_music!.audioUrl);
    notifyListeners();
  }

  //播放进度条回调
  void onAudioPositionChanged(Function(Duration p) callback) async {
    AudioPlayerMb().onAudioPositionChanged((Duration p) {
      // log("当前时长p ==> $p");
      callback(p);
    });
  }

  void onAudioComplete(Function callback) {
    AudioPlayerMb().onAudioComplete(() {
      callback();
    });
  }
}
