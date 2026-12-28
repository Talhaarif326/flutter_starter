import 'package:url_shortener_client/core/network/dio_client.dart';
import 'package:url_shortener_client/core/storage/token_storage_service.dart';
import 'package:url_shortener_client/features/auth/data/auth_api_service.dart';
import 'package:url_shortener_client/features/auth/data/auth_repository_impl.dart';
import 'package:url_shortener_client/features/auth/domain/auth_repository.dart';
import 'package:url_shortener_client/features/auth/presentation/auth_bloc.dart';
import 'package:url_shortener_client/features/urls/data/url_api_service.dart';
import 'package:url_shortener_client/features/urls/data/url_repository_impl.dart';
import 'package:url_shortener_client/features/urls/domain/url_repository.dart';
import 'package:url_shortener_client/features/urls/presentation/urls_bloc.dart';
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

  if (!getIt.isRegistered<AuthApiService>()) {
    getIt.registerLazySingleton<AuthApiService>(
      () => AuthApiService(getIt<DioClient>().dio),
    );
  }
  if (!getIt.isRegistered<UrlApiService>()) {
    getIt.registerLazySingleton<UrlApiService>(
      () => UrlApiService(getIt<DioClient>().dio),
    );
  }

  if (!getIt.isRegistered<AuthRepository>()) {
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        apiService: getIt<AuthApiService>(),
        tokenStorageService: getIt<TokenStorageService>(),
      ),
    );
  }
  if (!getIt.isRegistered<UrlRepository>()) {
    getIt.registerLazySingleton<UrlRepository>(
      () => UrlRepositoryImpl(getIt<UrlApiService>()),
    );
  }

  if (!getIt.isRegistered<AuthBloc>()) {
    getIt.registerFactory<AuthBloc>(
      () => AuthBloc(repository: getIt<AuthRepository>()),
    );
  }
  if (!getIt.isRegistered<UrlsBloc>()) {
    getIt.registerFactory<UrlsBloc>(
      () => UrlsBloc(repository: getIt<UrlRepository>()),
    );
  }
}
