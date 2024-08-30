import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/utils/coloors.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.zero, // 直角边框
      child: Drawer(
        backgroundColor: Coloors.white,
        child: ListView(
          // padding: EdgeInsets.zero,
          children: <Widget>[
            // DrawerHeader(
            //   decoration: BoxDecoration(
            //     color: Colors.blue,
            //   ),
            //   child: Text(
            //     'Menu',
            //     style: TextStyle(
            //       color: Colors.white,
            //       fontSize: 24,
            //     ),
            //   ),
            // ),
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
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/settings');
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text('Contact'),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/contact');
              },
            ),
          ],
        ),
      ),
    );
  }
}
