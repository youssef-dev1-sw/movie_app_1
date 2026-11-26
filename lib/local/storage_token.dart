import 'package:shared_preferences/shared_preferences.dart';

class StorageToken {
  Future<void> saveToken(String accesToken, String refreshToken) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("accec_token", accesToken);
    await pref.setString("refresh_token", refreshToken);
  }

  Future<void> saveIdUser(String userId) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("user_id", userId);
  }

  Future<String?>  getIdUser() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("user_id");
  }

  Future<String?> getAccecToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("accec_token");
  }

  Future<String?> getRefreshToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("refresh_token");
  }

  Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove("accec_token");
    await pref.remove("refresh_token");
  }

  // Future<Map<String, String>> authHeader() async {
  //   final token = {await getAccecToken(),await getRefreshToken()};

  //   if (token != null && token.isNotEmpty ) {
  //     return {};
  //   } else {
  //     return {'Authorization': 'Bearer $token'};
  //   }

  Future<bool> isLogged() async {
    final token = await getAccecToken();

    if (token != null) {
      return true;
    } else {
      return false;
    }
  }
}
