import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:music_barrage_app/common/extension/custom_theme_extensin.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';

ThemeData lightTheme() {
  final ThemeData base = ThemeData.light();
  return base.copyWith(
    scaffoldBackgroundColor: Coloors.white,
    // scaffoldBackgroundColor: Colors.purple.shade50.withOpacity(1),
    extensions: [
      CustomThemeExtension.lightMode,
    ],
    appBarTheme: AppBarTheme(
      systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Coloors.greenLight,
        foregroundColor: Coloors.backgroudLight,
        splashFactory: NoSplash.splashFactory,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Coloors.backgroudLight,
      modalBackgroundColor: Coloors.backgroudLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
    ),
    iconTheme: const IconThemeData(
      color: Coloors.black, // 设置图标颜色
    ),
    textTheme: const TextTheme(
      titleSmall: TextStyle(color: Coloors.black), // 主文本颜色
      // bodyText1: TextStyle(color: Coloors.white), // 主文本颜色
      // bodyText2: TextStyle(color: Coloors.grey),  // 辅助文本颜色
      // headline1: TextStyle(color: Coloors.white), // 标题1颜色
      // headline2: TextStyle(color: Coloors.white), // 标题2颜色
      // 根据需要继续定义其他文本样式
    ),
  );
}
