import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/repositories/auth/auth_repository.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';
part 'forgot_password_bloc.freezed.dart';

@injectable
class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final AuthRepository _authRepository;
  ForgotPasswordBloc(this._authRepository)
      : super(const ForgotPasswordState.initial()) {
    on<_SendForgotPassword>((event, emit) async {
      final response = await _authRepository.forgotPassword({
        'email': event.email,
      });
      response.fold((l) {
        emit(ForgotPasswordState.failed(l.message));
      }, (r) {
        if (r.success) {
          emit(ForgotPasswordState.success(
              r.message ?? 'Lupa password berhasil dikirim'));
        } else {
          emit(ForgotPasswordState.success(
              r.message ?? 'Lupa password gagal dikirim'));
        }
      });
    });
  }
}
