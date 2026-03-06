import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:tugasku/repositories/auth/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;
  LoginBloc(
    this._authRepository,
  ) : super(LoginInitial()) {
    on<Login>((event, emit) async {
      emit(LoginLoading());
      final response = await _authRepository.postSignIn({
        'email': event.email,
        'password': event.password,
      });
      response.fold((l) {
        emit(LoginFailed(message: l.message));
      }, (r) {
        emit(LoginSuccess());
      });
    });
  }
}
