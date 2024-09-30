import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/theme/theme_notifier.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/common/widgets/custom_alert_dialog.dart';
import 'package:music_barrage_app/feature/home/pages/select_files_page.dart';
import 'package:music_barrage_app/feature/login/pages/login_page.dart';
import 'package:music_barrage_app/common/global/language_notifier.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  late bool _ThemeSwitch;

  void _toggleSwitch(bool value) {
    setState(() {
      _ThemeSwitch = value;
    });
    Provider.of<ThemeNotifier>(context, listen: false).toggleTheme();
  }

  @override
  Widget build(BuildContext context) {
    int? selectedValue = 1; // 默认选中的值
    final languageNotifier = Provider.of<LanguageNotifier>(context);
    _ThemeSwitch = Provider.of<ThemeNotifier>(context).isDarkMode;
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: ListView(
        children: <Widget>[
          ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.zero, // 直角边框
              child: ClipOval(
                child: Image.network(
                  'http://182.92.157.51:9000/apps/images/7c64f12bddff2d3e27e68d740580a7e.jpg',
                  width: 30, // 图片宽度
                  height: 30, // 图片高度
                  fit: BoxFit.cover, // 保持图片比例填充
                ),
              ),
            ),
            title: Text('何以解忧_H'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          // ListTile(
          Card(
            margin:
                const EdgeInsets.only(top: 10, bottom: 5, left: 15, right: 15),
            color: Colors.black.withOpacity(0.7),
            child: const SizedBox(
              height: 100,
              width: 400,
              child: Center(
                  child: Text(
                'VIP',
                style: TextStyle(fontSize: 50),
              )),
            ),
          ),
          // ),
          Card(
            color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.85),
            margin:
                const EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 16.0, left: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '深夜模式',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      ),
                      Transform.scale(
                        scale: 0.8,
                        // 缩放整个 Switch
                        child: Switch(
                          value: _ThemeSwitch,
                          onChanged: _toggleSwitch,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      right: 0, left: 0, top: 0, bottom: 0),
                  child: Divider(
                    color: Colors.grey.withOpacity(0.2), // 线条颜色
                    height: 1, // 线条上下间距
                    thickness: 1, // 线条粗细
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      right: 32, left: 16, top: 10, bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '切换语言',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      ),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return CustomAlertDialog(
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    InkWell(
                                      onTap: () {
                                        selectedValue = 1;
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '系统默认',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.color),
                                            ),
                                            if (selectedValue == 1)
                                              const Icon(Icons.check,
                                                  color: Colors.green),
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        selectedValue = 2;
                                        languageNotifier
                                            .setLocale(Locale('zh'));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '简体中文',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.color),
                                            ),
                                            if (selectedValue == 2)
                                              const Icon(Icons.check,
                                                  color: Colors.green),
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        selectedValue = 3;
                                        languageNotifier
                                            .setLocale(Locale('en'));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'English',
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.color),
                                            ),
                                            if (selectedValue == 3)
                                              const Icon(Icons.check,
                                                  color: Colors.green),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        child: Text(
                          languageNotifier.getLanguageType(),
                          style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleSmall?.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 0, left: 0),
                  child: Divider(
                    color: Colors.grey.withOpacity(0.2), // 线条颜色
                    height: 1, // 线条上下间距
                    thickness: 1, // 线条粗细
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SelectFilesPage()),
                    );
                  },
                  // width: double.infinity,
                  // color: Coloors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    // 图标和文字从左开始排列
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(Icons.music_note, size: 16),
                      ),
                      Text(
                        '歌曲源',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 0, left: 0),
                  child: Divider(
                    color: Colors.grey.withOpacity(0.2), // 线条颜色
                    height: 1, // 线条上下间距
                    thickness: 1, // 线条粗细
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginPage()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start, // 图标和文字从左开始排列
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(Icons.settings, size: 16),
                      ),
                      Text(
                        '设置',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 0, left: 0),
                  child: Divider(
                    color: Colors.grey.withOpacity(0.2), // 线条颜色
                    height: 1, // 线条上下间距
                    thickness: 1, // 线条粗细
                  ),
                ),
                InkWell(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12), // 左下角圆角
                    bottomRight: Radius.circular(12), // 右下角圆角
                  ),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginPage()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start, // 图标和文字从左开始排列
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(Icons.outbond, size: 16),
                      ),
                      Text(
                        '注销',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
