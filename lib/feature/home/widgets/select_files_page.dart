import 'package:flutter/material.dart';
import 'package:music_barrage_app/feature/home/widgets/alert_dialog_widget.dart';

class SelectFilesPage extends StatefulWidget {
  const SelectFilesPage({super.key});

  @override
  State<SelectFilesPage> createState() => _SelectFilesPageState();
}

class _SelectFilesPageState extends State<SelectFilesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: const Center(
          child: Text(
            "歌曲源",
            style: TextStyle(fontSize: 16),
          ),
        ),
        leading: IconButton(
          icon: Icon(
            const IconData(0xe8ef, fontFamily: 'IconFont'), //
            size: 22.0,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              const IconData(0xe664, fontFamily: 'IconFont'), //
              size: 22.0,
              color: Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return const AlertDialogWidget();
                },
              );
            },

          ),
        ],
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: const Column(
        children: [
          Card(
            color: Colors.black,
            child: Text('本地存储'),
          ),
          Card(
            color: Colors.black,
            child: Text('阿里云'),
          ),
        ],
      ),
    );
  }
}
