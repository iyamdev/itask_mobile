import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tugasku/models/auth/login_response.dart';
import 'package:tugasku/services/preferences_service.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final PreferencesService _preferencesService;
  ProfileBloc(this._preferencesService) : super(const _Initial()) {
    on<_GetProfile>((event, emit) {
      String userJson = _preferencesService.getString(kUser)!;
      User user = User.fromJson(jsonDecode(userJson));
      emit(ProfileState.successGetProfile(user));
    });
    on<_Logout>((event, emit) async {
      await _preferencesService.remove(kUser);
      await _preferencesService.setBool(kIsLogin, false);
      await _preferencesService.remove(kToken);
      emit(const ProfileState.successLogout());
    });
  }
}
