import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/custom_slider_track_shape.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/utils/music_time_utils.dart';
import 'package:provider/provider.dart';

class FullScreenPlayerSlider extends StatefulWidget {
  const FullScreenPlayerSlider({super.key});

  @override
  State<FullScreenPlayerSlider> createState() => _FullScreenPlayerSliderState();
}

class _FullScreenPlayerSliderState extends State<FullScreenPlayerSlider> {
  //进度条
  double progress = 0.0;

  //当前秒数
  int currentSecond = 0;

  //当前时间
  String currentTime = "00:00";

  //总时间
  String totalTime = "00:00";
  late Timer _timer;
  late PlayerState playerState;
  bool _isCallbackAllowed = true; // Flag to control callback frequency
  bool _isDisposed = false; // Track whether the state object is disposed

  @override
  void initState() {
    super.initState();
    playerState = Provider.of<PlayerState>(context, listen: false);
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    _isDisposed = true; // Update the disposed flag
    _isCallbackAllowed = false; // Update the disposed flag
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_isDisposed) return; // Check if the state object is disposed
      if (_isCallbackAllowed) {
        _isCallbackAllowed = false;
        if (mounted) {
          log("更新数据 $progress");
          _onAudioComplete();
          _calculateProgress();
          _currentProgress();
        }
        _isCallbackAllowed = true;
      }
    });
  }

  void _calculateProgress() {
    //总时长
    double totalDuration = playerState.music.duration;
    totalTime = MusicTimeUtils.formatSeconds(totalDuration.toInt());
  }

  void _currentProgress() {
    //当前时间实时更新
    playerState.onAudioPositionChanged((event) {
      if (_isDisposed) return; // Check if the state object is disposed
      if (_isCallbackAllowed) {
        _isCallbackAllowed = false;
        if (mounted) {
          currentSecond = event.inSeconds;
          setState(() {
            currentTime = MusicTimeUtils.formatSeconds(currentSecond);
            // progress =
            //     (currentSecond / playerState.music.duration).clamp(0.0, 1.0);
            progress = currentSecond / playerState.music.duration;
          });
        }
        _isCallbackAllowed = true;
      }
    });
  }

  //播放完成回调
  void _onAudioComplete() {
    playerState.onAudioComplete(() {
      if (_isDisposed) return; // Check if the state object is disposed
      if (_isCallbackAllowed) {
        _isCallbackAllowed = false;
        if (mounted) {
          log("播放完成");
          setState(() {
            playerState.stop();
            progress = 0.0;
            currentTime = "00:00";
          });
          playerState.next();
        }
        _isCallbackAllowed = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Text(
            currentTime,
            style: TextStyle(color: Colors.grey[500], fontSize: 8),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackShape: CustomSliderTrackShape(), // 使用自定义的进度条形状
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 2, // 设置进度球的半径
              ),
              activeTrackColor: Colors.grey[500], // 设置已激活进度条的颜色
              inactiveTrackColor: Colors.grey[600], // 设置未激活进度条的颜色
            ),
            child: Slider(
              value: progress,
              activeColor: Colors.grey[500],
              inactiveColor: Colors.grey[600],
              min: 0,
              max: 1,
              // 拖动中
              onChanged: (value) {
                log("拖动中 $value");
                setState(() {
                  setState(() {
                    progress = value;
                    currentTime = MusicTimeUtils.formatSeconds(
                        (value * playerState.music.duration).toInt());
                  });
                });
              },
              // // 拖动开始
              onChangeStart: (value) {
                // 暂停
                playerState.pause();
              },
              // // // 拖动结束
              onChangeEnd: (value) {
                // 跳转到指定位置
                log("跳转到指定位置 ${value * playerState.music.duration}");
                playerState
                    .seekTo((value * playerState.music.duration).toInt());
                playerState.play();
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Text(
            totalTime,
            style: TextStyle(color: Colors.grey[500], fontSize: 8),
          ),
        ),
      ],
    );
  }
}
