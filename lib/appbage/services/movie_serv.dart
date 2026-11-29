
import 'package:dio/dio.dart';
import 'package:movie_app_1/appbage/models/movies_model.dart';
import 'package:retrofit/error_logger.dart';

import 'package:retrofit/http.dart';

part 'movie_serv.g.dart';

@RestApi(baseUrl: 'https://zqbswfxpzrbvibcvjvqn.supabase.co')
abstract class MovieServ {
  factory MovieServ(Dio dio)= _MovieServ;

  @GET('/rest/v1/my_movies')
  Future<List<MoviesModel>>getMovies();
}