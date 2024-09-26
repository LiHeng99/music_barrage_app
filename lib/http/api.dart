import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/adapter.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:music_barrage_app/common/global/global.dart';

export 'package:dio/dio.dart' show DioError;

class Api {
  BuildContext? context;
  late Options _options;
  static Dio dio = Dio(BaseOptions(
    baseUrl: 'http://192.168.1.5:7777/',
    headers: {
      HttpHeaders.acceptHeader: "application/vnd.github.squirrel-girl-preview,"
          "application/vnd.github.symmetra-preview+json",
    },
  ));

  Api([this.context]) {
    _options = Options(extra: {"context": context});
  }

  static void init() {
    dio.interceptors.add(Global.netCache);
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // 在请求之前可以进行一些操作，比如统一加上 token
        options.headers[HttpHeaders.authorizationHeader] = Global.token;
        return handler.next(options); // continue
      },
      onError: (DioError e, handler) {
        // 统一的错误处理
        print("Request Error: ${e.message}");
        return handler.next(e); // continue
      },
    ));

    // 如果是调试模式，设置代理并禁用证书校验
    if (!Global.isRelease) {
      (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
          (client) {
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
      };
    }
  }

  Future<Response> get(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      var r = await dio.get(
        path,
        queryParameters: queryParameters,
        options: options ?? _options,
      );
      return r;
    } on DioError catch (e) {
      print("GET Request failed: ${e.message}");
      rethrow;
    }
  }

  Future<Response> post(
      String path, {
        Map<String, dynamic>? data,
        Options? options,
      }) async {
    try {
      var r = await dio.post(
        path,
        data: data,
        options: options ?? _options,
      );
      return r;
    } on DioError catch (e) {
      print("POST Request failed: ${e.message}");
      rethrow;
    }
  }
  /// 处理 Dio 错误
  static String handleDioError(DioError e) {
    switch (e.type) {
      case DioErrorType.cancel:
        return "Request to API server was cancelled";
      case DioErrorType.connectTimeout:
        return "Connection timeout with API server";
      case DioErrorType.receiveTimeout:
        return "Receive timeout in connection with API server";
      case DioErrorType.response:
        return "Received invalid status code: ${e.response?.statusCode}";
      case DioErrorType.sendTimeout:
        return "Send timeout in connection with API server";
      case DioErrorType.other:
      default:
        return "Connection to API server failed due to internet connection";
    }
  }
  // 登录接口
  // Future<User> login(String login, String pwd) async {
  //   String basic = 'Basic ' + base64.encode(utf8.encode('$login:$pwd'));
  //   var r = await get(
  //     "/user",
  //     options: _options.copyWith(headers: {
  //       HttpHeaders.authorizationHeader: basic,
  //     }, extra: {
  //       "noCache": true,
  //     }),
  //   );
  //   dio.options.headers[HttpHeaders.authorizationHeader] = basic;
  //   Global.netCache.cache.clear();
  //   Global.token = basic;
  //   return User.fromJson(r.data);
  // }
  //
  // // 获取用户项目列表
  // Future<List<Repo>> getRepos({
  //   Map<String, dynamic>? queryParameters,
  //   refresh = false,
  // }) async {
  //   if (refresh) {
  //     _options.extra!.addAll({"refresh": true, "list": true});
  //   }
  //   var r = await get(
  //     "user/repos",
  //     queryParameters: queryParameters,
  //     options: _options,
  //   );
  //   return r.data!.map((e) => Repo.fromJson(e)).toList();
  // }
}
