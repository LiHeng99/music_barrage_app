import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:music_barrage_app/common/global/global.dart';
import 'package:music_barrage_app/http/api.dart';
import 'package:music_barrage_app/models/user.dart';

class UserApi {
  /// 用户登录接口
  static Future<User?> login(String username, String password) async {
    try {
      var response = await Api.dio.post(
        "/appBase/loginApp",
        options: Options(
          extra: {"noCache": true}, // 禁用缓存
        ),
        data: {"username": username, "password": password},
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> data = response.data['data'];
        // 更新公共头中的 authorization 信息
        String token = data['token'] ?? '';
        if (token.isNotEmpty) {
          Api.dio.options.headers[HttpHeaders.authorizationHeader] = token;
          // 清空缓存
          Global.netCache.cache.clear();
          // 更新全局 token
          Global.token = token;
        }
        // 解析用户信息
        if (data.containsKey('user') && data['user'] is Map<String, dynamic>) {
          Map<String, dynamic> userMap = data['user'];
          User user = User.fromJson(userMap);
          Global.setUser(user);
          return user; // 使用 User.fromJson 正确解析
        } else {
          throw Exception('User data is missing or invalid');
        }
      } else {
        print('Error: ${response.statusCode}');
        throw Exception('Login failed with status code ${response.statusCode}');
      }
    } on DioError catch (e) {
      // 处理 DioError 并将其转换为 Api 的统一错误处理
      throw Api.handleDioError(e);
    } catch (e) {
      // 处理其他非 Dio 错误
      print('Unexpected error: $e');
      throw Exception('An unexpected error occurred');
    }
  }

  //注册
  static Future<User?> register(String username, String password) async {
    try {
      var response = await Api.dio.post(
        "/appBase/registerApp",
        options: Options(
          extra: {"noCache": true}, // 禁用缓存
        ),
        data: {"username": username, "password": password},
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> data = response.data['data'];
        // 更新公共头中的 authorization 信息
        String token = data['token'] ?? '';
        if (token.isNotEmpty) {
          Api.dio.options.headers[HttpHeaders.authorizationHeader] = token;
          // 清空缓存
          Global.netCache.cache.clear();
          // 更新全局 token
          Global.token = token;
        }
        // 解析用户信息
        if (data.containsKey('user') && data['user'] is Map<String, dynamic>) {
          Map<String, dynamic> userMap = data['user'];
          return User.fromJson(userMap); // 使用 User.fromJson 正确解析
        } else {
          throw Exception('User data is missing or invalid');
        }
      } else {
        print('Error: ${response.statusCode}');
        throw Exception('Register failed with status code ${response.statusCode}');
      }
    } on DioError catch (e) {
      // 处理 DioError 并将其转换为 Api 的统一错误处理
      throw Api.handleDioError(e);
    } catch (e) {
      // 处理其他非 Dio 错误
      print('Unexpected error: $e');
      throw Exception('An unexpected error occurred');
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
