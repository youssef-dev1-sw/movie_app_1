import 'package:dio/dio.dart';
import 'package:movie_app_1/auth/models/login_request.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'auth_serv.g.dart';

@RestApi(baseUrl: 'https://zqbswfxpzrbvibcvjvqn.supabase.co')
abstract class AuthServ {
  factory AuthServ(Dio dio) = _AuthServ;

  @POST("/auth/v1/token?grant_type=password")
  Future<LoginResponse> login({@Body() required LoginRequest body});

  @POST('/auth/v1/signup')
  Future<void> signUp({@Body() required LoginRequest body});

  @POST('/auth/v1/logout')
  Future<void> logout();
}
