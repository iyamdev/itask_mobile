part of 'forgot_password_bloc.dart';

@freezed
class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState.initial() = _Initial;
  const factory ForgotPasswordState.success(String message) = ForgotPasswordSuccess;
  const factory ForgotPasswordState.failed(String message) = ForgotPasswordFailed;
}
