import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';

class FullScreenPlayerCommentButton extends StatefulWidget {
  const FullScreenPlayerCommentButton({super.key});

  @override
  State<FullScreenPlayerCommentButton> createState() =>
      _FullScreenPlayerCommentButtonState();
}

Widget _buildCommentButton(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      IconButton(
        icon: const Icon(
          Icons.star_border,
          color: Coloors.greyDark,
        ),
        onPressed: () {},
      ),
      //距离
      const SizedBox(
        width: 20,
      ),
      IconButton(
        icon: const Icon(
          Icons.download,
          color: Coloors.greyDark,
        ),
        onPressed: () {},
      ),
      const SizedBox(
        width: 20,
      ),
      IconButton(
        icon: const Icon(
          Icons.message_rounded,
          color: Coloors.greyDark,
        ),
        onPressed: () {},
      ),
      const SizedBox(
        width: 20,
      ),
      IconButton(
        icon: const Icon(
          Icons.more_vert,
          color: Coloors.greyDark,
        ),
        onPressed: () {},
      ),
    ],
  );
}

class _FullScreenPlayerCommentButtonState
    extends State<FullScreenPlayerCommentButton> {
  @override
  Widget build(BuildContext context) {
    return _buildCommentButton(context);
  }
}
