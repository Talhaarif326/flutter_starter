import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/network/api_response.dart';
import 'package:url_shortener_client/features/auth/data/auth_models.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;

  @POST('/users/signup')
  Future<ApiResponse<AuthDataModel>> signup(@Body() SignupRequestModel request);

  @POST('/users/login')
  Future<ApiResponse<AuthDataModel>> login(@Body() LoginRequestModel request);
}
