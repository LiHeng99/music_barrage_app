import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/extension/custom_theme_extensin.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';
import 'package:music_barrage_app/feature/login/widgets/login_form.dart';
import 'package:music_barrage_app/feature/login/widgets/register_form_widget.dart';
import 'package:music_barrage_app/language/generated/l10n.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage> {
  bool isLoginForm = true; // 初始状态为显示登录表单
  @override
  Widget build(BuildContext context) {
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
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CustomPage()),
                    );
                  },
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
            isLoginForm ? LoginForm() : const RegisterFormWidget(),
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
                      onPressed: () {
                        setState(() {
                          isLoginForm = !isLoginForm; // 切换表单
                        });
                        // Navigator.pushReplacement(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => const RegisterPage(),
                        //   ),
                        // );
                      },
                      child: Text(
                        isLoginForm
                            ? S.of(context).registerNewUser
                            : S.of(context).loginPage,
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
