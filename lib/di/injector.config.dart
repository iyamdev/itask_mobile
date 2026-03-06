// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i6;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:tugasku/di/app_module.dart' as _i17;
import 'package:tugasku/pages/auth/forgot_password/bloc/forgot_password_bloc.dart'
    as _i10;
import 'package:tugasku/pages/auth/login/bloc/login_bloc.dart' as _i11;
import 'package:tugasku/pages/home/history/bloc/history_bloc.dart' as _i15;
import 'package:tugasku/pages/home/home/bloc/task_bloc.dart' as _i16;
import 'package:tugasku/pages/home/home/bloc/update_task_bloc.dart' as _i14;
import 'package:tugasku/pages/home/profile/bloc/profile_bloc.dart' as _i5;
import 'package:tugasku/repositories/auth/auth_repository.dart' as _i8;
import 'package:tugasku/repositories/auth/auth_repository_impl.dart' as _i9;
import 'package:tugasku/repositories/task/task_repository.dart' as _i12;
import 'package:tugasku/repositories/task/task_repository_impl.dart' as _i13;
import 'package:tugasku/services/api_service.dart' as _i7;
import 'package:tugasku/services/preferences_service.dart' as _i4;
import 'package:shared_preferences/shared_preferences.dart' as _i3;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i1.GetIt> init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    await gh.factoryAsync<_i3.SharedPreferences>(
      () => appModule.preferences,
      instanceName: 'preferences',
      preResolve: true,
    );
    gh.factory<String>(
      () => appModule.baseUrl,
      instanceName: 'base_url',
    );
    gh.factory<String>(
      () => appModule.apiUrl,
      instanceName: 'api_url',
    );
    gh.factory<_i4.PreferencesService>(() => _i4.PreferencesService(
        gh<_i3.SharedPreferences>(instanceName: 'preferences')));
    gh.factory<_i5.ProfileBloc>(
        () => _i5.ProfileBloc(gh<_i4.PreferencesService>()));
    gh.lazySingleton<_i6.Dio>(
      () => appModule.dio(
        gh<String>(instanceName: 'api_url'),
        gh<_i4.PreferencesService>(),
      ),
      instanceName: 'dio',
    );
    await gh.factoryAsync<_i7.ApiService>(
      () => appModule.apiService(
        gh<String>(instanceName: 'base_url'),
        gh<_i6.Dio>(instanceName: 'dio'),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i8.AuthRepository>(() => _i9.AuthRepositoryImpl(
          gh<_i7.ApiService>(),
          gh<_i4.PreferencesService>(),
        ));
    gh.factory<_i10.ForgotPasswordBloc>(
        () => _i10.ForgotPasswordBloc(gh<_i8.AuthRepository>()));
    gh.factory<_i11.LoginBloc>(() => _i11.LoginBloc(gh<_i8.AuthRepository>()));
    gh.lazySingleton<_i12.TaskRepository>(
        () => _i13.TaskRepositoryImpl(gh<_i7.ApiService>()));
    gh.factory<_i14.UpdateTaskBloc>(
        () => _i14.UpdateTaskBloc(gh<_i12.TaskRepository>()));
    gh.factory<_i15.HistoryBloc>(
        () => _i15.HistoryBloc(gh<_i12.TaskRepository>()));
    gh.factory<_i16.TaskBloc>(() => _i16.TaskBloc(gh<_i12.TaskRepository>()));
    return this;
  }
}

class _$AppModule extends _i17.AppModule {}
