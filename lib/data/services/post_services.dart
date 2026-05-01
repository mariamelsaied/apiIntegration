import 'package:api_integration/core/constants.dart';
import 'package:api_integration/data/models/post_model.dart';
import 'package:dio/dio.dart';

class PostService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Constants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<PostModel>> getPosts() async {
    try {
      final response = await _dio.get('/posts');

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((postJson) => PostModel.fromjson(postJson)).toList();
      } else {
        throw Exception("The data not loaded: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw "There is error: $e";
    }
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return "No Internet";
      case DioExceptionType.connectionTimeout:
        return "Time out";
      case DioExceptionType.badResponse:
        return "Error : ${error.response?.statusCode}";
      default:
        return "Sorry, Try again in another time";
    }
  }
}
