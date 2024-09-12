import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/extension/custom_theme_extensin.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';
import 'package:music_barrage_app/language/generated/l10n.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    void onPressed() {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CustomPage()),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.theme.gradientBackground, // 访问自定义渐变背景
        ),
        child: Column(
          children: [
            // 文字
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.topRight,
                padding: const EdgeInsets.only(
                    top: 30, bottom: 0, left: 0, right: 15),
                child: TextButton(
                  onPressed: onPressed,
                  child: Text(
                    S.of(context).experience,
                    style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).textTheme.titleSmall?.color),
                  ),
                ),
              ),
            ),
            // 图标
            Expanded(
              flex: 6,
              child: Center(
                child: Container(
                  width: 80, // Width of the container
                  height: 80, // Height of the container
                  decoration: BoxDecoration(
                    color: Colors.purple.shade300.withOpacity(0.6),
                    shape: BoxShape.circle, // Makes the container circular
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(4, 4), // Shadow offset
                        blurRadius: 8, // Shadow blur radius
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      IconData(0xe699, fontFamily: 'IconFont'),
                      // Ensure this is correct
                      color: Colors.white,
                      // color: Colors.purple.shade300.withOpacity(1),
                      size: 60,
                    ),
                  ),
                ),
              ),
            ),
            // 登录框
            Expanded(
              flex: 8,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.only(
                      top: 0, bottom: 0, left: 50, right: 50),
                  constraints: const BoxConstraints(maxWidth: 400),
                  // Set a max width for the form
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // User name input field
                      Container(
                        margin: const EdgeInsets.only(bottom: 8.0),
                        // Add space between input fields and button
                        child: SizedBox(
                          height: 40,
                          child: TextField(
                            style: TextStyle(
                              color:
                                  Theme.of(context).textTheme.titleSmall?.color,
                            ),
                            decoration: InputDecoration(
                              hintText: S.of(context).username,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 0.0),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(32.0),
                                borderSide: const BorderSide(
                                  color: Colors.grey, // 未选中时的边框颜色
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(32.0),
                                borderSide: BorderSide(
                                  color: Colors.purple.shade300
                                      .withOpacity(0.8), // 选中（输入时）的边框颜色
                                  width: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // User password input field
                      Container(
                        margin: const EdgeInsets.only(bottom: 8.0),
                        // Add space between input fields and button
                        child: SizedBox(
                          height: 40,
                          child: TextField(
                            cursorColor: Colors.transparent, // 光标颜色
                            style: TextStyle(
                              color:
                                  Theme.of(context).textTheme.titleSmall?.color,
                            ),
                            obscureText: true, // Hide password text
                            decoration: InputDecoration(
                              hintText: S.of(context).password,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 0.0),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(32.0),
                                borderSide: const BorderSide(
                                  color: Colors.grey, // 未选中时的边框颜色
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(32.0),
                                borderSide: BorderSide(
                                  color: Colors.purple.shade300
                                      .withOpacity(0.8), // 选中（输入时）的边框颜色
                                  width: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Login button
                      SizedBox(
                        width: double.infinity,
                        // Ensure button matches the width of the input fields
                        child: SizedBox(
                          height: 40,
                          child: TextButton(
                            onPressed: onPressed,
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor:
                                  Colors.purple.shade300.withOpacity(0.8),
                              // Set text color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    32.0), // Rounded corners
                              ),
                              // padding: const EdgeInsets.symmetric(
                              //     vertical: 0.0), // Add vertical padding
                            ),
                            child: Text(S.of(context).login),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        S.of(context).otherwise,
                        style: TextStyle(
                            fontSize: 12,
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      ),
                    ),
                    Text(
                      '|',
                      style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).textTheme.titleSmall?.color),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        S.of(context).register,
                        style: TextStyle(
                            fontSize: 12,
                            color:
                                Theme.of(context).textTheme.titleSmall?.color),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
