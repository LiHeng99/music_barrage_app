import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_barrage_app/common/player/player_state.dart';
import 'package:music_barrage_app/common/widgets/glass_bottom_navigation_bar.dart';
import 'package:music_barrage_app/feature/home/pages/search_page.dart';
import 'package:music_barrage_app/feature/my/pages/my_page.dart';
import 'package:music_barrage_app/feature/recommend/pages/recommend_page.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PlayerState()),
      ],
      child: const MusicBarrageApp(),
    ),
  );
}

class MusicBarrageApp extends StatefulWidget  {
  const MusicBarrageApp({super.key});
  @override
  _MusicBarrageAppState createState() => _MusicBarrageAppState();
}

class _MusicBarrageAppState extends State<MusicBarrageApp>{
  int _selectedIndex = 0;

  // 底部导航栏选项对应的页面列表
  static const List<Widget> _pages = <Widget>[
    RecommendPage(),
    SearchPage(),
    MyPage(),
    // 添加更多页面
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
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
          themeMode: ThemeMode.system,
          home: Scaffold(
            body: Center(
              child: _pages[_selectedIndex], // 显示当前选择的页面
            ),
            bottomNavigationBar: GlassBottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
            ),
          ),
        );
      },
    );
  }
}