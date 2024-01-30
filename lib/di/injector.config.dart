// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i5;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:itask/di/app_module.dart' as _i10;
import 'package:itask/pages/auth/login/bloc/login_bloc.dart' as _i9;
import 'package:itask/repositories/auth/auth_repository.dart' as _i7;
import 'package:itask/repositories/auth/auth_repository_impl.dart' as _i8;
import 'package:itask/services/api_service.dart' as _i6;
import 'package:itask/services/preferences_service.dart' as _i4;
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
    gh.lazySingleton<_i5.Dio>(
      () => appModule.dio(
        gh<String>(instanceName: 'api_url'),
        gh<_i4.PreferencesService>(),
      ),
      instanceName: 'dio',
    );
    await gh.factoryAsync<_i6.ApiService>(
      () => appModule.apiService(
        gh<String>(instanceName: 'base_url'),
        gh<_i5.Dio>(instanceName: 'dio'),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i7.AuthRepository>(() => _i8.AuthRepositoryImpl(
          gh<_i6.ApiService>(),
          gh<_i4.PreferencesService>(),
        ));
    gh.factory<_i9.LoginBloc>(() => _i9.LoginBloc(gh<_i7.AuthRepository>()));
    return this;
  }
}

class _$AppModule extends _i10.AppModule {}
