import 'package:movie_app_1/appbage/models/movies_model.dart';

class FavouriteRespondModel {
  final int id;
  final String user_id;
  final int movie_id;
  final MoviesModel my_movies;

  FavouriteRespondModel({
    required this.id,
    required this.user_id,
    required this.movie_id,
    required this.my_movies,
  });

  factory FavouriteRespondModel.fromJson(Map<String, dynamic> json) {
    return FavouriteRespondModel(
      id: json['id'],
      user_id: json['user_id'],
      movie_id: json['movie_id'],
      my_movies: MoviesModel.fromJson(json['my_movies']),
    );
  }
}
