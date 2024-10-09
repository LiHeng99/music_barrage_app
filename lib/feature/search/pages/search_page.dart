import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        titleSpacing: 0,
        leading: IconButton(
          icon: Icon(
            const IconData(0xe8ef, fontFamily: 'IconFont'),
            size: 25.0,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () {
            Navigator.of(context).pop();
            // Scaffold.of(context).openDrawer(); // 确保在正确的上下文中调用
          },
        ),
        actions: [
          TextButton(
            child: Text(
              '搜索',
              style: TextStyle(
                  color: Theme.of(context).textTheme.titleSmall?.color),
            ),
            onPressed: () {},
          )
        ],
        title: ClipRRect(
          borderRadius: BorderRadius.circular(20), // 圆
          child: Container(
            height: 35,
            color: Theme.of(context)
                .textTheme
                .bodySmall
                ?.color!
                .withOpacity(0.1), //
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Padding(
                //   padding: const EdgeInsets.only(
                //       top: 5, bottom: 5, left: 15, right: 10),
                //   child: Icon(
                //     const IconData(0xe67e, fontFamily: 'IconFont'),
                //     size: 16.0,
                //     color: Theme.of(context).textTheme.bodySmall?.color,
                //   ),
                // ),
                Expanded(
                  child: TextField(
                    style: TextStyle(
                        fontWeight: FontWeight.w300, // 字体变细
                        fontSize: 15,
                        color: Theme.of(context).textTheme.titleSmall?.color),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        const IconData(0xe67e, fontFamily: 'IconFont'),
                        size: 16.0,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                      ),
                      hintText: '此生不换 青鸟飞鱼',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(32.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 0.0),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(32.0),
                        borderSide: const BorderSide(
                          color: Colors.white, // 未选中时的边框颜色
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(32.0),
                        borderSide: const BorderSide(
                          color: Colors.white,
                          //     .withOpacity(0.8), // 选中（输入时）的边框颜色
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: const Center(child: Text('搜索页面')),
    );
  }
}
