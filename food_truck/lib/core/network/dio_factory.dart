import 'package:dio/dio.dart';

class DioFactory {
  static Dio create() {
    final dio = Dio();

    dio.options = BaseOptions(
      baseUrl:
      'https://jsonplaceholder.typicode.com',
      connectTimeout:
      const Duration(seconds: 30),
      receiveTimeout:
      const Duration(seconds: 30),
      sendTimeout:
      const Duration(seconds: 30),
      contentType: 'application/json',
      responseType: ResponseType.json,
    );

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false,
      ),
    );

    return dio;
  }
}