import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:provider/provider.dart';

class FullScreenPlayerPlayButton extends StatefulWidget {
  const FullScreenPlayerPlayButton({super.key});

  @override
  State<FullScreenPlayerPlayButton> createState() =>
      _FullScreenPlayerPlayButtonState();
}

Widget _buildPlayButton(BuildContext context) {
  final playerState = Provider.of<PlayerState>(context);
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      IconButton(
        icon: const Icon(
          Icons.repeat,
          color: Coloors.greyDark,
        ),
        onPressed: () {},
      ),
      const SizedBox(
        width: 20,
      ),
      IconButton(
        icon: const Icon(
          Icons.skip_previous,
          color: Coloors.greyDark,
        ),
        onPressed: () {
          playerState.previous();
        },
      ),
      // 距离
      const SizedBox(
        width: 15,
      ),
      // 播放按钮
      Transform.scale(
        scale: 2.0, // 调整按钮大小
        child: IconButton(
          icon: playerState.isPlaying
              ? const Icon(
                  Icons.pause_circle,
                  color: Coloors.greyDark,
                )
              : const Icon(
                  Icons.play_circle,
                  color: Coloors.greyDark,
                ),
          onPressed: () {
            if (playerState.isPlaying) {
              playerState.pause();
              // playerState.pauseRotate();
            } else {
              playerState.play();
              // playerState.playRotate();
            }
          },
        ),
      ),
      const SizedBox(
        width: 15,
      ),
      IconButton(
        icon: const Icon(
          Icons.skip_next,
          color: Coloors.greyDark,
        ),
        onPressed: () {
          playerState.next();
        },
      ),
      const SizedBox(
        width: 20,
      ),
      IconButton(
        icon: const Icon(
          Icons.playlist_play,
          color: Coloors.greyDark,
        ),
        onPressed: () {},
      ),
    ],
  );
}

class _FullScreenPlayerPlayButtonState
    extends State<FullScreenPlayerPlayButton> {
  @override
  Widget build(BuildContext context) {
    return _buildPlayButton(context);
  }
}
