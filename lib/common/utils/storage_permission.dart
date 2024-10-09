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