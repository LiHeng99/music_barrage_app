import 'package:dio/dio.dart';
import 'package:music_barrage_app/common/global/global.dart';
import 'package:music_barrage_app/http/api.dart';
import 'package:music_barrage_app/models/app_music.dart';

class RecommendApi {
  // 首页
  static Future<List<AppMusic>> getRecommendList(int userId) async {
    var response = await Api.dio.get(
      "/appMusic/getAppMusicPublic",
      options: Options(
        headers: {"x-token": Global.token},
        extra: {"noCache": false},
      ),
      // data: {"userId": userId},
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> data = response.data['data'];
      if (data.containsKey('list') &&
          data['list'] is List) {
        List<dynamic> recommendations = data['list'];
        return recommendations
            .map((item) => AppMusic.fromJson(item))
            .toList();
      } else {
        throw Exception('Recommendations data is missing or invalid');
      }
    } else {
      print('Error: ${response.statusCode}');
      throw Exception('Login failed with status code ${response.statusCode}');
    }
    // try {
    //
    // } on DioError catch (e) {
    //   // 处理 DioError 并将其转换为 Api 的统一错误处理
    //   throw Api.handleDioError(e);
    // } catch (e) {
    //   // 处理其他非 Dio 错误
    //   print('Unexpected error: $e');
    //   throw Exception('An unexpected error occurred');
    // }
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
