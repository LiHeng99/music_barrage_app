import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:music_barrage_app/common/extension/custom_theme_extensin.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';

ThemeData darkTheme() {
  final ThemeData base = ThemeData.dark();
  return base.copyWith(
    scaffoldBackgroundColor: Coloors.backgroudDark,
    extensions: [
      CustomThemeExtension.darkMode,
    ],
    appBarTheme: const AppBarTheme(
      systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Coloors.greenDark,
        foregroundColor: Coloors.backgroudDark,
        splashFactory: NoSplash.splashFactory,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Coloors.greyBcakground,
      modalBackgroundColor: Coloors.greyBcakground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
    ),
    iconTheme: const IconThemeData(
      color: Coloors.white, // 设置图标颜色
    ),
    textTheme: TextTheme(
      titleSmall: TextStyle(color: Coloors.white), // 主文本颜色
      // bodyText1: TextStyle(color: Coloors.white), // 主文本颜色
      // bodyText2: TextStyle(color: Coloors.grey),  // 辅助文本颜色
      // headline1: TextStyle(color: Coloors.white), // 标题1颜色
      // headline2: TextStyle(color: Coloors.white), // 标题2颜色
      // 根据需要继续定义其他文本样式
    ),
    //输入框字体颜色
    hintColor: Coloors.black,
    textButtonTheme: const TextButtonThemeData(
    )
  );
}
