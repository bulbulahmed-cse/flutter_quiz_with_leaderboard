import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/services/api_service/dio_client.dart';
import '../core/services/api_service/url.dart';
import '../core/services/storage/shared_pref_storage_service.dart';
import '../core/services/storage/storage_service.dart';

@module
abstract class RegisterModule {

  // Inject ShareHelper with injected SharedPreferences instance
  @LazySingleton(as: StorageService)
  SharedPrefStorageService get sharedPrefStorageService;

  @lazySingleton
  Dio get dio => Dio(
    BaseOptions(
      baseUrl: URL.baseUrl,
      receiveTimeout: const Duration(minutes: 2), // Replace with your API base URL
    ),
  );

  @singleton
  DioClient dioClient(Dio dio, StorageService storageService) => DioClient(dio, storageService);
}
