import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';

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
          gradient: LinearGradient(
            colors: [
              Colors.purple.shade50.withOpacity(1),
              Theme.of(context).scaffoldBackgroundColor
            ],
            stops: const [0.0, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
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
                    '立即体验',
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
                    // border: Border.all(
                    //   color: Colors.purple.shade300, // Border color
                    //   width: 1, // Border width
                    // ),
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
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Username',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(32.0),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 12.0),
                          ),
                        ),
                      ),
                      // User password input field
                      Container(
                        margin: const EdgeInsets.only(bottom: 8.0),
                        // Add space between input fields and button
                        child: TextField(
                          obscureText: true, // Hide password text
                          decoration: InputDecoration(
                            hintText: 'Password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(32.0),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 12.0),
                          ),
                        ),
                      ),
                      // Login button
                      SizedBox(
                        width: double.infinity,
                        // Ensure button matches the width of the input fields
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
                            padding: const EdgeInsets.symmetric(
                                vertical: 16.0), // Add vertical padding
                          ),
                          child: const Text('LOGIN'),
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
                        '其它方式登录',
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
                        '注册为新用户',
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
