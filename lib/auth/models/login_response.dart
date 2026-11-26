import 'package:movie_app_1/auth/models/user_model.dart';

class LoginResponse {
  final String access_token;
  final String refresh_token;
  final UserModel user;

  LoginResponse({
    required this.access_token,
    required this.refresh_token,
    required this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      access_token: json["access_token"],
      refresh_token: json["refresh_token"],
      user: UserModel.fromJson(json["user"]),
    );
  }
}
