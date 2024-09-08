import 'package:flutter/material.dart';

class RecommendAppBarWidget extends StatelessWidget {
  const RecommendAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            const IconData(0xe630, fontFamily: 'IconFont'),
            size: 25.0,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () {
            Scaffold.of(context).openDrawer(); // 确保在正确的上下文中调用
          },
        ),
        const SizedBox(width: 5),
        Flexible(
          child: SizedBox(
            height: 35,
            child: TextField(
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).textTheme.titleSmall?.color, // Text color based on theme
              ),
              decoration: InputDecoration(
                hintText: '搜索内容',
                hintStyle: TextStyle(
                  color: Theme.of(context).textTheme.titleSmall?.color, // Hint text color based on theme
                  fontSize: 14, // Hint text font size
                ),
                filled: true,
                fillColor: Theme.of(context).inputDecorationTheme.fillColor, // Background color based on theme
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
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 5),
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
      // backgroundColor: Colors.black.withOpacity(0.5),
    );
  }
}
