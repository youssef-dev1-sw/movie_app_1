
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/Interceptors/auth_interceptor.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:movie_app_1/auth/notifiers/login_notifier.dart';
import 'package:movie_app_1/auth/notifiers/logout_notifier.dart';
import 'package:movie_app_1/auth/notifiers/signup_notifier.dart';
import 'package:movie_app_1/auth/servicies/auth_serv.dart';
import 'package:movie_app_1/local/storage_token.dart';


final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://zqbswfxpzrbvibcvjvqn.supabase.co',
      headers: {
        'apikey': 'sb_publishable_rgJTaU1zmo5kkmkQ3e8goA_s_qe9HcU',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    AuthInterceptor(
      ref: ref,
      storage: StorageToken(),
      dio: dio,
    ),
  );

  return dio;
});

final authServProvider = Provider<AuthServ>((ref) {
  return AuthServ(ref.read(dioProvider));
});

// Auth
final loginNotifierProvider =
    AsyncNotifierProvider<LoginNotifier, LoginResponse?>(LoginNotifier.new);

final logOutNotifierProvider =
    AsyncNotifierProvider<LogoutNotifier, void>(LogoutNotifier.new);

final signUptNotifierProvider =
    AsyncNotifierProvider<SignupNotifier, void>(SignupNotifier.new);
// Auth

// Check Auth
final isLoggedProvider = FutureProvider<bool>((ref) async {
  final storage = StorageToken();
  return await storage.isLogged();
});
// Check Auth
