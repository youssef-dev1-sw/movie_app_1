import 'package:dio/dio.dart';
import 'package:movie_app_1/favorite/models/favoritere_quest_model.dart';
import 'package:movie_app_1/favorite/models/favourite_respond_model.dart';
import 'package:movie_app_1/favorite/models/favourite_search_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'favourite_serv.g.dart';

@RestApi(baseUrl: 'https://zqbswfxpzrbvibcvjvqn.supabase.co')
abstract class FavouriteServ {
  factory FavouriteServ(Dio dio) = _FavouriteServ;

  @POST('/rest/v1/favourite')
  Future<void> addToFavourite({@Body() required FavoritereQuestModel body});

  @GET('/rest/v1/favourite?select=*,my_movies(*)')
  Future<List<FavouriteRespondModel>> getAllFavourite();

  @DELETE('/rest/v1/favourite')
  Future<void> deleteSpecMovie({@Query('id') required String id});

  @DELETE('/rest/v1/favourite')
  Future<void> deleteAllMovies({@Query('user_id') required String userId});

  @GET('/rest/v1/favourite?select=id')
  Future<List<FavouriteSearchModel>> searchInFav({
    @Query('user_id') required String userId,
    @Query('movie_id') required String movieId,
  });
}
