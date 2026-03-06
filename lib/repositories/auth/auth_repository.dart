import 'package:tugasku/models/auth/login_response.dart';
import 'package:tugasku/models/response/dynamic_response.dart';
import 'package:tugasku/models/response/error_response.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<ErrorResponse, LoginResponse>> postSignIn(
      Map<String, String> params);
  Future<Either<ErrorResponse, DynamicResponse>> forgotPassword(
      Map<String, String> params);
}
