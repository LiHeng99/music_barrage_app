import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';

extension CustomThemedTheme on BuildContext {
  CustomThemeExtension get theme {
    return Theme.of(this).extension<CustomThemeExtension>()!;
  }
}

class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  // 预定义的 light 模式
  static final CustomThemeExtension lightMode = CustomThemeExtension(
    circleImageColor: const Color(0xFF25D366),
    greyColor: Coloors.greyLight,
    blueColor: Coloors.blueLight,
    langBtnBgColor: Colors.white,
    langBtnHighlightColor: const Color(0xFFE8E8ED),
    authAppBarTextColor: Coloors.greenLight,
    homeAppBarTextColor: Coloors.black,
    homeAppBarBgColor: Coloors.white,
    gradientBackground: const LinearGradient(
      colors: [Color(0xFFF3E5F5), Colors.white],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  );

  // 预定义的 dark 模式
  static final CustomThemeExtension darkMode = CustomThemeExtension(
    circleImageColor: Coloors.greenDark,
    greyColor: Coloors.greyDark,
    blueColor: Coloors.blueDark,
    langBtnBgColor: const Color(0xFF182229),
    langBtnHighlightColor: const Color(0xFF09141A),
    authAppBarTextColor: const Color(0xFFE9EDEF),
    homeAppBarTextColor: Coloors.white,
    homeAppBarBgColor: Coloors.black,
    gradientBackground: const LinearGradient(
      colors: [Color(0xFF09141A), Color(0xFF182229)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  );

  // 属性定义
  final Color? circleImageColor;
  final Color? greyColor;
  final Color? blueColor;
  final Color? langBtnBgColor;
  final Color? langBtnHighlightColor;
  final Color? authAppBarTextColor;
  final Color? homeAppBarTextColor;
  final Color? homeAppBarBgColor;
  final LinearGradient? gradientBackground; // 新增渐变背景属性

  const CustomThemeExtension({
    this.circleImageColor,
    this.greyColor,
    this.blueColor,
    this.langBtnBgColor,
    this.langBtnHighlightColor,
    this.authAppBarTextColor,
    this.homeAppBarTextColor,
    this.homeAppBarBgColor,
    this.gradientBackground,
  });

  @override
  CustomThemeExtension copyWith({
    Color? circleImageColor,
    Color? greyColor,
    Color? blueColor,
    Color? langBtnBgColor,
    Color? langBtnHighlightColor,
    Color? authAppBarTextColor,
    Color? homeAppBarTextColor,
    Color? homeAppBarBgColor,
    LinearGradient? gradientBackground,
  }) {
    return CustomThemeExtension(
      circleImageColor: circleImageColor ?? this.circleImageColor,
      greyColor: greyColor ?? this.greyColor,
      blueColor: blueColor ?? this.blueColor,
      langBtnBgColor: langBtnBgColor ?? this.langBtnBgColor,
      langBtnHighlightColor:
      langBtnHighlightColor ?? this.langBtnHighlightColor,
      authAppBarTextColor: authAppBarTextColor ?? this.authAppBarTextColor,
      homeAppBarTextColor: homeAppBarTextColor ?? this.homeAppBarTextColor,
      homeAppBarBgColor: homeAppBarBgColor ?? this.homeAppBarBgColor,
      gradientBackground: gradientBackground ?? this.gradientBackground,
    );
  }

  @override
  CustomThemeExtension lerp(
      ThemeExtension<CustomThemeExtension>? other, double t) {
    if (other is! CustomThemeExtension) return this;
    return CustomThemeExtension(
      circleImageColor: Color.lerp(circleImageColor, other.circleImageColor, t),
      greyColor: Color.lerp(greyColor, other.greyColor, t),
      blueColor: Color.lerp(blueColor, other.blueColor, t),
      langBtnBgColor: Color.lerp(langBtnBgColor, other.langBtnBgColor, t),
      langBtnHighlightColor:
      Color.lerp(langBtnHighlightColor, other.langBtnHighlightColor, t),
      authAppBarTextColor:
      Color.lerp(authAppBarTextColor, other.authAppBarTextColor, t),
      homeAppBarTextColor:
      Color.lerp(homeAppBarTextColor, other.homeAppBarTextColor, t),
      homeAppBarBgColor: Color.lerp(homeAppBarBgColor, other.homeAppBarBgColor, t),
      gradientBackground:
      LinearGradient.lerp(gradientBackground, other.gradientBackground, t),
    );
  }
}
