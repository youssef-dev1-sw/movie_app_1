import 'package:dio/dio.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:movie_app_1/auth/refresh_token/models/refresh_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'refresh_serv.g.dart';

@RestApi(baseUrl: 'sb_publishable_rgJTaU1zmo5kkmkQ3e8goA_s_qe9HcU')
abstract class RefreshServ {
  factory RefreshServ(Dio dio) = _RefreshServ;

  @POST('/auth/v1/token?grant_type=refresh_token')
  Future<LoginResponse> newRefreshToken({
    @Body() required RefreshRequestModel body,
  });
}
