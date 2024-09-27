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
      body: Column(
        children: [
          // Expanded(
          //   flex: 1,
          //   child: Container(
          //     // height: 100.0,
          //     // width: 100.0,
          //     color: Colors.deepPurple.withOpacity(0.1),
          //   ),
          // ),
          // Expanded(
          //   flex: 8,
          //   child: Container(
          //     color: Colors.deepPurple.withOpacity(0.1),
          //   ),
          // ),
          // Expanded(
          //   flex: 1,
          //   child: Container(
          //     color: Colors.deepPurple.withOpacity(0.6),
          //   ),
          // ),
        ],
      ),
    );
  }
}
