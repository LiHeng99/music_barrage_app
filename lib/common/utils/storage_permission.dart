import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> getStoragePermission() async {
  late PermissionStatus myPermission;

  /// 读取系统权限
  if (defaultTargetPlatform == TargetPlatform.android) {
    myPermission = await Permission.storage.request();
  } else {
    myPermission = await Permission.storage.request();
  }

  if (myPermission != PermissionStatus.granted) {
    return false;
  } else {
    return true;
  }
}

void checkPermission() async {
  // 请求存储权限
  final permissionState = await getStoragePermission();
  if (permissionState) {
    // 权限被授予
    await Permission.storage.request().isGranted;
  } else {
    // 权限被拒绝 打开手机上该App的权限设置页面
    openAppSettings();
  }
}
// 检查并请求存储权限
Future<bool> requestStoragePermissions() async {
  // 检查当前是否已拥有权限
  if (await Permission.storage.isGranted) {
    return true; // 已经拥有权限
  } else {
    // 请求权限
    PermissionStatus status = await Permission.storage.request();

    // 检查是否成功获得权限
    return status == PermissionStatus.granted;
  }
}

// 申请所有存储权限
Future<bool> requestAllStoragePermissions() async {
  // 请求读取、写入和管理外部存储的权限
  Map<Permission, PermissionStatus> statuses = await [
    Permission.storage,
    Permission.manageExternalStorage, // 管理存储权限（仅Android 11及以上）
  ].request();

  // 检查是否所有权限都授予
  bool allGranted = statuses.values.every((status) => status.isGranted);
  return allGranted;
}



Future<List<FileSystemEntity>> fetchFiles(String path) async {
  if (await Permission.storage.request().isGranted) {
    try {
      print("文件地址: $path");
      final directory = Directory(path);
      if (await directory.exists()) {
        var list = await directory
            .list()
            .where((entity) {
          // 只保留文件
          if (FileSystemEntity.isFileSync(entity.path)) {
            // 检查文件扩展名是否是音乐文件格式
            String extension = entity.path.split('.').last.toLowerCase();
            return ['mp3', 'wav', 'flac', 'aac', 'ogg', 'm4a'].contains(extension);
          }
          return false;
        })
            .toList();
        print("音乐文件列表: $list");
        return list;
      } else {
        print("目录不存在: $path");
        return [];
      }
    } catch (e) {
      print('获取文件列表出错: $e');
      return [];
    }
  } else {
    print("存储权限被拒绝");
    return Future.error("没有存储访问权限");
  }
}

// Future<bool> _requestPermission() async {
//   // 检查并请求存储权限
//   if (Platform.isAndroid) {
//     // 针对 Android 13 及以上版本
//     if (await Permission.storage.isDenied) {
//       // 请求 READ_EXTERNAL_STORAGE 权限
//       var status = await Permission.storage.request();
//       if (status.isGranted) return true;
//     }
//
//     // 针对 Android 13
//     if (await Permission.photos.isDenied ||
//         await Permission.videos.isDenied ||
//         await Permission.audio.isDenied) {
//       var statuses = await [
//         Permission.photos,
//         Permission.videos,
//         Permission.audio,
//       ].request();
//
//       if (statuses[Permission.photos]!.isGranted &&
//           statuses[Permission.videos]!.isGranted &&
//           statuses[Permission.audio]!.isGranted) {
//         return true;
//       }
//     }
//   } else {
//     // 对于 iOS 或其他平台，可以根据需要添加权限请求
//     return true;
//   }
//   return false;
// }