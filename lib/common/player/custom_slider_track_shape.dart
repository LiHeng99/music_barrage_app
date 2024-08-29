import 'package:flutter/material.dart';

class CustomSliderTrackShape extends RoundedRectSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    const double trackHeight = 1; // 设置已激活的进度条高度
    final double trackLeft = offset.dx + 6; // 左侧间距
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - 12; // 水平间距

    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
