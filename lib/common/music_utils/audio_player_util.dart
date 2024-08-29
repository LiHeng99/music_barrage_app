import 'dart:math';

import 'package:audioplayers/audioplayers.dart';

class AudioPlayerUtil {
  static AudioPlayerUtil? _instance;
  AudioPlayer _audioPlayer = AudioPlayer();

  // Duration _currentPosition = Duration.zero;
  factory AudioPlayerUtil() => _getInstance();

  static AudioPlayerUtil get instance => _getInstance();

  static AudioPlayerUtil _getInstance() {
    _instance ??= AudioPlayerUtil._internal();
    return _instance!;
  }

  AudioPlayerUtil._internal() {
    _audioPlayer = AudioPlayer();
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
