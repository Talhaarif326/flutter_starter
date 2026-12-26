import 'package:flutter_starter/core/network/dio_client.dart';
import 'package:flutter_starter/core/storage/token_storage_service.dart';
import 'package:get_it/get_it.dart';

// Application-wide service locator shared across screens and BLoCs.
final getIt = GetIt.instance;

// Register dependencies bottom-up: storage/network -> data sources -> repositories -> BLoCs.
void setUpLocator() {
  // 1. Core services
  if (!getIt.isRegistered<TokenStorageService>()) {
    getIt.registerLazySingleton<TokenStorageService>(
      () => TokenStorageService(),
    );
  }

  if (!getIt.isRegistered<DioClient>()) {
    getIt.registerLazySingleton<DioClient>(
      () => DioClient(tokenStorageService: getIt<TokenStorageService>()),
    );
  }

  // 2. Feature data sources (Retrofit)
  // getIt.registerLazySingleton<ExampleApiService>(
  //   () => ExampleApiService(getIt<DioClient>().dio),
  // );

  // 3. Feature repositories
  // getIt.registerLazySingleton<ExampleRepository>(
  //   () => ExampleRepositoryImpl(getIt<ExampleApiService>()),
  // );

  // 4. Feature BLoCs
  // getIt.registerFactory<ExampleBloc>(
  //   () => ExampleBloc(repository: getIt<ExampleRepository>()),
  // );
}
