import 'package:flutter/material.dart';

class RecommendAppBarWidget extends StatelessWidget {
  const RecommendAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          IconButton(
            icon: const Icon(
              IconData(0xe630, fontFamily: 'IconFont'),
              size: 25.0,
              color: Colors.black,
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer(); // 确保在正确的上下文中调用
            },
          ),
          const SizedBox(width: 5),
          Flexible(
            child: TextField(
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '搜索内容',
                filled: true,
                fillColor: Colors.white.withOpacity(0.8), // 白色半透明背景
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 0, horizontal: 10),
              ),
            ),
          ),
          const SizedBox(width: 5),
          IconButton(
            icon: const Icon(
              IconData(0xe609, fontFamily: 'IconFont'),
              size: 25.0,
              color: Colors.black87,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('听歌识曲')),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.black.withOpacity(0.5),
    );
  }
}
