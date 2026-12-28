import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:url_shortener_client/core/network/api_response.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/network/api_safe_call.dart';
import 'package:url_shortener_client/core/storage/token_storage_service.dart';
import 'package:url_shortener_client/features/auth/data/auth_api_service.dart';
import 'package:url_shortener_client/features/auth/data/auth_models.dart';
import 'package:url_shortener_client/features/auth/domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.apiService,
    required this.tokenStorageService,
  });

  final AuthApiService apiService;
  final TokenStorageService tokenStorageService;

  @override
  Future<ApiResult<bool>> restoreSession() {
    return apiSafeCall(() async {
      final result = await tokenStorageService.getAccessToken();
      if (result case ApiSuccess<String?>(:final data)) {
        return data != null && data.isNotEmpty;
      }
      if (result case ApiFailure<String?>(:final error)) {
        throw error;
      }
      throw const UnknownApiException(
        message: 'Unable to read the saved session.',
        statusCode: 500,
      );
    });
  }

  @override
  Future<ApiResult<void>> signup({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    return _authenticate(
      () => apiService.signup(
        SignupRequestModel(
          name: name,
          email: email,
          password: password,
          confirmPassword: confirmPassword,
        ),
      ),
    );
  }

  @override
  Future<ApiResult<void>> login({
    required String email,
    required String password,
  }) {
    return _authenticate(
      () =>
          apiService.login(LoginRequestModel(email: email, password: password)),
    );
  }

  Future<ApiResult<void>> _authenticate(
    Future<ApiResponse<AuthDataModel>> Function() request,
  ) {
    return apiSafeCall(() async {
      final response = await request();
      final token = response.data?.token;
      if (response.status != 'success' || token == null || token.isEmpty) {
        throw UnknownApiException(
          message: response.message.isNotEmpty
              ? response.message
              : 'The server did not return an access token.',
          statusCode: response.statusCode,
        );
      }

      final storageResult = await tokenStorageService.writeAccessToken(token);
      if (storageResult case ApiFailure<void>(:final error)) {
        throw error;
      }
    });
  }

  @override
  Future<ApiResult<void>> logout() {
    return apiSafeCall(() async {
      final result = await tokenStorageService.deleteAccessToken();
      if (result case ApiFailure<void>(:final error)) {
        throw error;
      }
    });
  }
}
