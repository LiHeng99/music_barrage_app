import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/widgets/custom_page.dart';
import 'package:music_barrage_app/http/user_api.dart';
import 'package:music_barrage_app/language/generated/l10n.dart';

class RegisterFormWidget extends StatefulWidget {
  const RegisterFormWidget({super.key});

  @override
  _RegisterFormWidgetState createState() => _RegisterFormWidgetState();
}

class _RegisterFormWidgetState extends State<RegisterFormWidget> {
  // 创建 TextEditingController 来管理输入内容
  final TextEditingController _usernameController = TextEditingController();
  // final TextEditingController _nickNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // 释放资源
    _usernameController.dispose();
    // _nickNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _register() async {
    String username = _usernameController.text;
    String password = _passwordController.text;

    // 显示加载状态
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    try {
      // 调用 UserApi 登录
      var user = await UserApi.register(username, password);

      // 登录成功后关闭加载状态并跳转页面
      Navigator.pop(context); // 关闭加载提示框
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CustomPage()),
      );

      // 显示登录成功的 SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('注册成功，欢迎 ${user?.nickName}')),
      );
    } catch (e) {
      // 登录失败处理
      Navigator.pop(context); // 关闭加载提示框
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('注册失败'),
            content: Text(e.toString()),
            actions: <Widget>[
              TextButton(
                child: const Text('确定'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      // 登录框
      flex: 8,
      child: Center(
        child: Container(
          padding:
              const EdgeInsets.only(top: 0, bottom: 0, left: 50, right: 50),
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
                    controller: _usernameController, // 绑定 controller
                    style: TextStyle(
                      color: Theme.of(context).textTheme.titleSmall?.color,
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
              // Container(
              //   margin: const EdgeInsets.only(bottom: 8.0),
              //   // Add space between input fields and button
              //   child: SizedBox(
              //     height: 40,
              //     child: TextField(
              //       controller: _nickNameController, // 绑定 controller
              //       style: TextStyle(
              //         color: Theme.of(context).textTheme.titleSmall?.color,
              //       ),
              //       decoration: InputDecoration(
              //         hintText: S.of(context).nickName,
              //         border: OutlineInputBorder(
              //           borderRadius: BorderRadius.circular(32.0),
              //         ),
              //         contentPadding: const EdgeInsets.symmetric(
              //             horizontal: 16.0, vertical: 0.0),
              //         enabledBorder: OutlineInputBorder(
              //           borderRadius: BorderRadius.circular(32.0),
              //           borderSide: const BorderSide(
              //             color: Colors.grey, // 未选中时的边框颜色
              //             width: 1.0,
              //           ),
              //         ),
              //         focusedBorder: OutlineInputBorder(
              //           borderRadius: BorderRadius.circular(32.0),
              //           borderSide: BorderSide(
              //             color: Colors.purple.shade300
              //                 .withOpacity(0.8), // 选中（输入时）的边框颜色
              //             width: 1.0,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              // User password input field
              Container(
                margin: const EdgeInsets.only(bottom: 8.0),
                // Add space between input fields and button
                child: SizedBox(
                  height: 40,
                  child: TextField(
                    controller: _passwordController,
                    // 绑定 controller
                    cursorColor: Colors.transparent,
                    // 光标颜色
                    style: TextStyle(
                      color: Theme.of(context).textTheme.titleSmall?.color,
                    ),
                    obscureText: true,
                    // Hide password text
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
                    onPressed: _register,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.purple.shade300.withOpacity(0.8),
                      // Set text color
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(32.0), // Rounded corners
                      ),
                      // padding: const EdgeInsets.symmetric(
                      //     vertical: 0.0), // Add vertical padding
                    ),
                    child: Text(S.of(context).register),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
