import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/models/auth/login_response.dart';
import 'package:tugasku/models/response/dynamic_response.dart';
import 'package:tugasku/models/response/error_response.dart';
import 'package:tugasku/services/api_service.dart';
import 'package:tugasku/services/preferences_service.dart';

import 'auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;
  final PreferencesService _preference;

  AuthRepositoryImpl(
    this._apiService,
    this._preference,
  );

  @override
  Future<Either<ErrorResponse, LoginResponse>> postSignIn(
      Map<String, String> params) async {
    try {
      Response response =
          await _apiService.dio.post('/v1/auth/login', data: params);
      if (response.statusCode == HttpStatus.ok) {
        final r = LoginResponse.fromJson(response.data);
        await _preference.setString(kToken, r.data.token);
        await _apiService.setToken(r.data.token);
        await _preference.setBool(kIsLogin, true);
        await _preference.setString(kUser, jsonEncode(r.data.user.toJson()));
        return right(r);
      } else {
        return left(ErrorResponse(
          success: false,
          message: response.data['message'],
        ));
      }
    } on DioException catch (e) {
      try {
        return left(ErrorResponse(
          success: false,
          message: e.response?.data['message'],
        ));
      } catch (e) {
        return left(const ErrorResponse(
          success: false,
          message: 'Gagal Login',
        ));
      }
    } catch (e) {
      return left(ErrorResponse(
        success: false,
        message: e.toString(),
      ));
    }
  }

  @override
  Future<Either<ErrorResponse, DynamicResponse>> forgotPassword(
      Map<String, String> params) async {
    try {
      Response response = await _apiService.dio.post(
        '/v1/auth/forgot-password',
        data: params,
      );
      if (response.statusCode == HttpStatus.ok) {
        final r = DynamicResponse.fromJson(response.data);
        return right(r);
      } else {
        return left(ErrorResponse(
          success: false,
          message: response.data['message'],
        ));
      }
    } on DioException catch (e) {
      try {
        return left(ErrorResponse(
          success: false,
          message: e.response?.data['message'],
        ));
      } catch (e) {
        return left(const ErrorResponse(
          success: false,
          message: 'Gagal Mengirim Lupa Password',
        ));
      }
    } catch (e) {
      return left(const ErrorResponse(
        success: false,
        message: 'Gagal Mengirim Lupa Password',
      ));
    }
  }
}
