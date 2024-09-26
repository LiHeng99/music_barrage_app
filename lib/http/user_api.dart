import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:music_barrage_app/common/global/global.dart';
import 'package:music_barrage_app/http/api.dart';
import 'package:music_barrage_app/models/user.dart';

class UserApi {
  /// 用户登录接口
  static Future<User> login(String username, String password) async {
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    try {
      var response = await Api.dio.post(
        "/appBase/loginApp",
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: basicAuth,
          },
          extra: {"noCache": true}, // 禁用缓存
        ),
        data: {"username": username, "password": password},
      );

      // 登录成功后更新公共头（authorization），此后的所有请求都会带上用户身份信息
      Api.dio.options.headers[HttpHeaders.authorizationHeader] = basicAuth;
      // 清空所有缓存
      Global.netCache.cache.clear();
      // 更新全局 token 信息
      Global.token = basicAuth;

      // 返回用户信息
      return User.fromJson(response.data);
    } on DioError catch (e) {
      // 处理 Dio 错误
      throw Api.handleDioError(e);
    }
  }

  /// 获取用户项目列表
// static Future<List<Repo>> getRepos({Map<String, dynamic>? queryParameters, bool refresh = false}) async {
//   Options options = Options();
//   if (refresh) {
//     options.extra = {"refresh": true, "list": true}; // 下拉刷新
//   }
//
//   try {
//     var response = await Api.dio.get<List>(
//       "user/repos",
//       queryParameters: queryParameters,
//       options: options,
//     );
//
//     // 转换响应数据为 Repo 列表
//     return response.data!.map((e) => Repo.fromJson(e)).toList();
//   } on DioError catch (e) {
//     // 处理 Dio 错误
//     throw Api.handleDioError(e);
//   }
// }
}
