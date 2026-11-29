class MoviesModel {
  final int id;
  final String trailer_url;
  final String poster_url;
  final String overview;
  final String title;
  final double rating;

  MoviesModel({
    required this.id,
    required this.trailer_url,
    required this.poster_url,
    required this.overview,
    required this.title,
    required this.rating,
  });

  factory MoviesModel.fromJson(Map<String, dynamic> json) {
    return MoviesModel(
      id: json['id'],
      trailer_url: json['trailer_url'],
      poster_url: json['poster_url'],
      overview: json['overview'],
      title: json['title'],
      rating: (json['rating'] as num).toDouble(),
    );
  }
}