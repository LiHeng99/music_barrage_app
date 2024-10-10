import 'dart:async';
import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';

class AudioPlayerMb {
  static AudioPlayerMb? _instance;
  AudioPlayer _audioPlayer = AudioPlayer();
  // Duration _currentPosition = Duration.zero;
  factory AudioPlayerMb() => _getInstance();
  static AudioPlayerMb get instance => _getInstance();

  static AudioPlayerMb _getInstance() {
    _instance ??= AudioPlayerMb._internal();
    return _instance!;
  }

  AudioPlayerMb._internal() {
    _audioPlayer = AudioPlayer();
  }

  //根据进度播放
  Future<int> playAudio(String path) async {
    try {
      // await _audioPlayer.setSourceDeviceFile(path);
      // var encodeComponent = Uri.encodeComponent(path);
      await _audioPlayer.play(UrlSource(path));
      return 1;
    } catch (e) {
      //释放资源
      log("播放报错 ==> 播放地址 $path");
      //等待一秒重新播放
      // await Future.delayed(const Duration(seconds: 3));
    }
    return 0;
  }

  void pauseAudio() {
    _audioPlayer.pause();
  }

  // 根据本地url播放
  Future<void> playLocal(String path) async {
    try {
      var encodeComponent = Uri.encodeComponent(path);
      _audioPlayer.play(UrlSource(encodeComponent));
    } catch (e) {
      log("播放报错 ==> $e");
    }
  }
  //根据网络url播放

  //暂停

  //停止

  void stopAudio() {
    _audioPlayer.stop();
  }

  StreamSubscription? _completeSubscription; // 定义一个成员变量来保存回调函数的监听器引用

  //播放完成回调
  void onAudioComplete(Function callback) async {
    _completeSubscription?.cancel(); // 取消之前的回调函数
    _completeSubscription = _audioPlayer.onPlayerComplete.listen((event) {
      callback();
    });
  }

  //播放进度条回调
  void onAudioPositionChanged(Function(Duration p) callback) {
    Future.delayed(const Duration(seconds: 1));
    _audioPlayer.onPositionChanged.listen((event) {
      // log("当前时长 ==> $event");
      // _currentPosition = event;
      callback(event);
    });
  }
  //播放错误回调

  //播放状态回调

  //循环播放
  // void setLooping(bool loop) {
  //   _audioPlayer.setLoopMode(loop ? LoopMode.one : LoopMode.off);
  // }
  //播放速度
  // void setSpeed(double speed) {
  //   _audioPlayer.set(speed);
  // }

  //播放音量
  void setVolume(double volume) {
    _audioPlayer.setVolume(volume);
  }

  //播放进度
  void seekTo(int seconds) {
    _audioPlayer.seek(Duration(seconds: seconds));
  }

  //获取时长
  Future<int> getDuration(String path) async {
    await _audioPlayer.setSourceUrl(path);
    final res = await _audioPlayer.getDuration();
    if (res == null) {
      return 0;
    }
    return res.inSeconds;
  }
}
