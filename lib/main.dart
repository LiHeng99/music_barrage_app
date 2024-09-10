import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
        ChangeNotifierProvider(create: (_) => PlayerState()),
        ChangeNotifierProvider(create: (_) => GlassBottomNavigationNotifier()),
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
          debugShowCheckedModeBanner: false,
          title: "Music Barrage App",
          theme: themeData,
          // theme: themeData,
          themeMode: ThemeMode.system,
          home: const SplashScreen(),
          // home: SplashScreen(),LoginPage
        );
      },
    );
  }
}
