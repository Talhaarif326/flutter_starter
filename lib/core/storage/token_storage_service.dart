import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/network/api_safe_call.dart';

// Persist auth tokens in platform secure storage and surface errors via ApiResult.
class TokenStorageService {
  TokenStorageService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  static const String _accessTokenKey = 'access_token';

  Future<ApiResult<String?>> getAccessToken() {
    return apiSafeCall(() => _storage.read(key: _accessTokenKey));
  }

  Future<ApiResult<void>> writeAccessToken(String value) {
    return apiSafeCall(
      () => _storage.write(key: _accessTokenKey, value: value),
    );
  }

  Future<ApiResult<void>> deleteAccessToken() {
    return apiSafeCall(() => _storage.delete(key: _accessTokenKey));
  }
}
