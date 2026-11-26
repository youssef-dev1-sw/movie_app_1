class RefreshRequestModel {
  final String refresh_token;

  RefreshRequestModel({
    required this.refresh_token,
  });

  factory RefreshRequestModel.fromJson(Map<String, dynamic> json) {
    return RefreshRequestModel(
      refresh_token: json['refresh_token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'refresh_token': refresh_token,
    };
  }
}