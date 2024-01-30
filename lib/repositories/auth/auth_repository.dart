import 'package:itask/models/auth/login_response.dart';
import 'package:itask/models/response/error_response.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<ErrorResponse, LoginResponse>> postSignIn(Map<String, String> params);
}
