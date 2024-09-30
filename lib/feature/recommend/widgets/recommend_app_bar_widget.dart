import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/feature/search/pages/search_page.dart';

class RecommendAppBarWidget extends StatefulWidget
    implements PreferredSizeWidget {
  const RecommendAppBarWidget({super.key});

  @override
  State<RecommendAppBarWidget> createState() => _RecommendAppBarWidgetState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _RecommendAppBarWidgetState extends State<RecommendAppBarWidget> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        toolbarHeight: 100,
        titleSpacing: 0,
        // 去掉左右的间距
        leading: IconButton(
          icon: Icon(
            const IconData(0xe630, fontFamily: 'IconFont'),
            size: 25.0,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () {
            Scaffold.of(context).openDrawer(); // 确保在正确的上下文中调用
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              const IconData(0xe609, fontFamily: 'IconFont'),
              size: 25.0,
              color: Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('听歌识曲')),
              );
            },
          ),
        ],
        // title: const RecommendAppBarWidget(),

        title: ClipRRect(
          borderRadius: BorderRadius.circular(20), // 圆
          child: Container(
            height: 35,
            color: Theme.of(context).textTheme.bodySmall?.color!.withOpacity(0.1), //
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      top: 5, bottom: 5, left: 15, right: 10),
                  child: Icon(
                    const IconData(0xe67e, fontFamily: 'IconFont'),
                    size: 16.0,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SearchPage()));
                    },
                    child: Text(
                      '此生不换 青鸟飞鱼',
                      style: TextStyle(
                          fontWeight: FontWeight.w300, // 字体变细
                          fontSize: 15,
                          color: Theme.of(context).textTheme.bodySmall?.color),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: 5, bottom: 5, left: 5, right: 15),
                  child: Icon(
                    const IconData(0xe67f, fontFamily: 'IconFont'),
                    size: 16.0,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                ),
              ],
            ),
          ),
        )
        // const SizedBox(width: 5),
        // backgroundColor: Colors.black.withOpacity(0.5),
        );
  }
}
