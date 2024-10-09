import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_barrage_app/common/global/global.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/theme/dark_theme.dart';
import 'package:music_barrage_app/common/theme/light_theme.dart';
import 'package:music_barrage_app/common/theme/theme_notifier.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_notifier.dart';
import 'package:music_barrage_app/feature/login/pages/login_page.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';
import 'package:music_barrage_app/feature/recommend/widgets/recommend_app_bar_widget.dart';
import 'package:music_barrage_app/feature/splash/pages/splash_screen.dart';
import 'package:music_barrage_app/language/generated/l10n.dart';
import 'package:music_barrage_app/common/global/language_notifier.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageNotifier()),
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
        ChangeNotifierProvider(create: (_) => PlayerState()),
        ChangeNotifierProvider(create: (_) => GlassBottomNavigationNotifier()),
        ChangeNotifierProvider(create: (_) => Global()),
      ],
      child: const MusicBarrageApp(),
    ),
  );
}

class MusicBarrageApp extends StatefulWidget {
  const MusicBarrageApp({super.key});

  @override
  _MusicBarrageAppState createState() => _MusicBarrageAppState();
}

class _MusicBarrageAppState extends State<MusicBarrageApp> {

  @override
  Widget build(BuildContext context) {
    // 使用 Provider 来获取当前主题
    final isDarkMode = Provider.of<ThemeNotifier>(context).isDarkMode;
    final languageNotifier = Provider.of<LanguageNotifier>(context);
    // final brightness = MediaQuery.of(context).platformBrightness;
    final ThemeData themeData =  isDarkMode ? darkTheme() : lightTheme();
    // final ThemeData themeData = brightness == Brightness.dark ? darkTheme() : lightTheme();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ));

    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          locale: languageNotifier.locale, // 动态设置语言
          localizationsDelegates: const [
            S.delegate, // 自动生成的国际化类
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales, // 支持的语言

          debugShowCheckedModeBanner: false,
          title: "Music Barrage App",
          theme: themeData,
          themeMode: ThemeMode.system,
          home: const SplashScreen(),
          // home: SplashScreen(),LoginPage
        );
      },
    );
  }
}
