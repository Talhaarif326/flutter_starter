import 'package:flutter_test/flutter_test.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:url_shortener_client/core/network/api_response.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/storage/token_storage_service.dart';
import 'package:url_shortener_client/features/auth/data/auth_api_service.dart';
import 'package:url_shortener_client/features/auth/data/auth_models.dart';
import 'package:url_shortener_client/features/auth/data/auth_repository_impl.dart';

class _AuthApiServiceStub implements AuthApiService {
  _AuthApiServiceStub(this.response);

  final ApiResponse<AuthDataModel> response;

  @override
  Future<ApiResponse<AuthDataModel>> login(LoginRequestModel request) async =>
      response;

  @override
  Future<ApiResponse<AuthDataModel>> signup(SignupRequestModel request) async =>
      response;
}

class _TokenStorageStub implements TokenStorageService {
  String? token;

  @override
  Future<ApiResult<String?>> getAccessToken() async => ApiResult.success(token);

  @override
  Future<ApiResult<void>> writeAccessToken(String value) async {
    token = value;
    return const ApiResult.success(null);
  }

  @override
  Future<ApiResult<void>> deleteAccessToken() async {
    token = null;
    return const ApiResult.success(null);
  }
}

void main() {
  group('AuthRepositoryImpl.login', () {
    test('persists the token from the API response data envelope', () async {
      final storage = _TokenStorageStub();
      final repository = AuthRepositoryImpl(
        apiService: _AuthApiServiceStub(
          ApiResponse(
            status: 'success',
            statusCode: 201,
            message: 'Logged in',
            data: const AuthDataModel(token: 'test-token'),
          ),
        ),
        tokenStorageService: storage,
      );

      final result = await repository.login(
        email: 'user@example.com',
        password: 'password123',
      );

      expect(result, isA<ApiSuccess<void>>());
      expect(storage.token, 'test-token');
    });

    test('rejects a success response without a usable token', () async {
      final storage = _TokenStorageStub();
      final repository = AuthRepositoryImpl(
        apiService: _AuthApiServiceStub(
          ApiResponse(
            status: 'success',
            statusCode: 201,
            message: 'Logged in',
            data: const AuthDataModel(token: ''),
          ),
        ),
        tokenStorageService: storage,
      );

      final result = await repository.login(
        email: 'user@example.com',
        password: 'password123',
      );

      expect(result, isA<ApiFailure<void>>());
      expect(storage.token, isNull);
      result.when(
        success: (_) => fail('Expected missing token to fail'),
        failure: (error) => expect(error, isA<UnknownApiException>()),
      );
    });
  });
}
