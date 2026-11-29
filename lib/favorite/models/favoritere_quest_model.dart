class FavoritereQuestModel {
  final String user_id;
  final int movie_id;

  FavoritereQuestModel({required this.user_id, required this.movie_id});

  Map<String, Object> toJson() {
    return {
      'user_id': user_id,
      'movie_id': movie_id
      };
  }
}
