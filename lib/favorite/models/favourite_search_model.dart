class FavouriteSearchModel {
  final int id;

  FavouriteSearchModel({required this.id});

  factory FavouriteSearchModel.fromJson(Map<String, dynamic> json) {
    return FavouriteSearchModel(
      id: json['id'],
    );
  }
}