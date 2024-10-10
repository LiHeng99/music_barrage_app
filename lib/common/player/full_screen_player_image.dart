import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:provider/provider.dart';

class FullScreenPlayerImage extends StatefulWidget {
  const FullScreenPlayerImage({super.key});

  @override
  State<FullScreenPlayerImage> createState() => _FullScreenPlayerImageState();
}

class _FullScreenPlayerImageState extends State<FullScreenPlayerImage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  //AutomaticKeepAliveClientMixin
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late PlayerState playerState;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );
    _rotationAnimation = Tween(begin: 0.0, end: 1.0).animate(_controller);
    playerState = Provider.of<PlayerState>(context, listen: false);
    playerState
        .addListener(() => _onPlayerStateChanged(AnimationStatus.forward));
    if (playerState.isPlaying) {
      _controller.repeat();
    }
  }

  // @override
  // void dispose() {
  //   playerState.removeListener(() => {
  //     _onPlayerStateChanged(AnimationStatus.forward)
  //   });
  //   _controller.dispose();
  //   super.dispose();
  // }
  @override
  void dispose() {
    _controller.stop(); // 停止动画控制器
    if (_controller.isAnimating) {
      playerState.removeListener(
          () => _onPlayerStateChanged(AnimationStatus.dismissed));
      _controller.reset();
    }
    _controller.dispose();
    super.dispose();
  }

  void _onPlayerStateChanged(AnimationStatus status) {
    // 确保动画控制器没有被释放
    if (_controller.isAnimating) {
      if (playerState.isPlaying) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return GestureDetector(
      child: RotationTransition(
        turns: _rotationAnimation,
        child: const ClipOval(
          child: Image(
            height: 300,
            width: 300,
            image: AssetImage("assets/images/av.png"),
          ),
        ),
      ),
    );
  }
}
