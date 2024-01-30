import 'package:dio/dio.dart';

class ApiService {
  final String url;
  final Dio dio;

  ApiService(this.url, this.dio);

  static Future<ApiService> init(String url, Dio dio) async {
    return ApiService(url, dio);
  }

  setToken(String? token) {
    dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Access-Control-Allow-Headers': 'Access-Control-Allow-Origin, Accept',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }
}
