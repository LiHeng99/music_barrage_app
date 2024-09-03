// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:music_barrage_app/common/widgets/custom_drawer.dart';
//
// class BackgroundScaffold extends StatelessWidget {
//   final Widget body;
//
//   // final PreferredSizeWidget? appBar;
//   final Widget? bottomNavigationBar;
//
//   const BackgroundScaffold({
//     Key? key,
//     required this.body,
//     // this.appBar,
//     this.bottomNavigationBar,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: const CustomDrawer(),
//       // appBar: appBar,
//       body: Stack(
//         children: [
//           Container(
//             color: Colors.white,
//           ),
//           SingleChildScrollView(child: body),
//         ],
//       ),
//       bottomNavigationBar: bottomNavigationBar,
//     );
//   }
// }
