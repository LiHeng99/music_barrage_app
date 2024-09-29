import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';
import 'package:music_barrage_app/feature/search/pages/search_page.dart';

class HomeAppBarWidget extends StatefulWidget
    implements PreferredSizeWidget {
  const HomeAppBarWidget({super.key});

  @override
  State<HomeAppBarWidget> createState() => _HomeAppBarWidgetState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _HomeAppBarWidgetState extends State<HomeAppBarWidget> {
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
            const IconData(0xe62b, fontFamily: 'IconFont'),
            size: 22.0,
            color: Coloors.customColor,//Theme.of(context).iconTheme.color,
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('添加')),
            );
          },
        ),
      ],
      // title: const RecommendAppBarWidget(),
      title: SizedBox(
        // const SizedBox(width: 5),
        height: 35,
        child: TextField(
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const SearchPage()));
          },
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Theme.of(context)
                .textTheme
                .titleSmall
                ?.color, // Text color based on theme
          ),
          decoration: InputDecoration(
            hintText: '搜索内容',
            hintStyle: TextStyle(
              color: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.color, // Hint text color based on theme
              fontSize: 12, // Hint text font size
            ),
            filled: false,
            fillColor: Theme.of(context).inputDecorationTheme.fillColor,
            // Background color based on theme
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50), // Rounded corners
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50), // Rounded corners
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50), // Rounded corners
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
          ),
        ),
      ),
      // const SizedBox(width: 5),
      // backgroundColor: Colors.black.withOpacity(0.5),
    );
  }
}
