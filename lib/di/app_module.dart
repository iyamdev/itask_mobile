import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/consts/app_consts.dart';
import 'package:tugasku/services/api_service.dart';
import 'package:tugasku/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class AppModule {
  @Named('preferences')
  @preResolve
  Future<SharedPreferences> get preferences async =>
      await SharedPreferences.getInstance();

  @Named('base_url')
  String get baseUrl => AppConsts.baseUrl;

  @Named('api_url')
  String get apiUrl => AppConsts.apiUrl;

  @Named('dio')
  @lazySingleton
  Dio dio(
    @Named('api_url') String url,
    PreferencesService preferences,
  ) {
    return Dio(BaseOptions(
        baseUrl: url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          if (preferences.token != null)
            'Authorization': 'Bearer ${preferences.token}',
        },
        receiveTimeout: const Duration(milliseconds: 10000),
        connectTimeout: const Duration(milliseconds: 10000),
        validateStatus: (int? status) => (status ?? 0) > 0));
  }

  @preResolve
  Future<ApiService> apiService(
    @Named('base_url') String url,
    @Named('dio') Dio dio,
  ) async =>
      ApiService.init(url, dio);
}
