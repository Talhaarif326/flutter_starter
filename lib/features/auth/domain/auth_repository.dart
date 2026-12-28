import 'package:url_shortener_client/core/network/api_result.dart';

abstract interface class AuthRepository {
  Future<ApiResult<bool>> restoreSession();

  Future<ApiResult<void>> signup({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  });

  Future<ApiResult<void>> login({
    required String email,
    required String password,
  });

  Future<ApiResult<void>> logout();
}
