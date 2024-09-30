import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final Widget? title;
  final Widget? content;

  const CustomAlertDialog({super.key, this.title, this.content});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      title: title,
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.6,
        child: Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 0, left: 0, right: 0),
          child: content,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(
            "取消",
            style: TextStyle(
              fontSize: 15,
              color: Theme.of(context).textTheme.titleSmall?.color,
            ),
          ),
        ),
      ],
    );
  }
}
