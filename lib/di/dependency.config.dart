// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../app_controller_bloc.dart' as _i316;
import '../core/services/api_service/dio_client.dart' as _i543;
import '../core/services/storage/shared_pref_storage_service.dart' as _i918;
import '../core/services/storage/storage_service.dart' as _i958;
import '../features/quiz/bloc/quiz_bloc.dart' as _i323;
import '../repositories/quiz_repository.dart' as _i927;
import '../repositories/splash_repository.dart' as _i563;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.factory<_i918.SharedPrefStorageService>(
        () => _i918.SharedPrefStorageService());
    gh.factory<_i316.AppControllerBloc>(() => _i316.AppControllerBloc());
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i958.StorageService>(
        () => registerModule.sharedPrefStorageService);
    gh.singleton<_i543.DioClient>(() => registerModule.dioClient(
          gh<_i361.Dio>(),
          gh<_i958.StorageService>(),
        ));
    gh.factory<_i927.QuizRepository>(
        () => _i927.QuizRepository(dioClient: gh<_i543.DioClient>()));
    gh.factory<_i563.SplashRepository>(
        () => _i563.SplashRepository(dioClient: gh<_i543.DioClient>()));
    gh.factory<_i323.QuizBloc>(
        () => _i323.QuizBloc(quizRepository: gh<_i927.QuizRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {
  @override
  _i918.SharedPrefStorageService get sharedPrefStorageService =>
      _i918.SharedPrefStorageService();
}
