import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/background_scaffold.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  @override
  Widget build(BuildContext context) {
    // return BackgroundScaffold(
    return Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MyPage()),
            );
          },
          child: const Text('去详情页'),
        ),
      );
    // );
  }
}
