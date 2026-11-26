import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';
import 'package:movie_app_1/auth/refresh_token/notifiers/refresh_notifier.dart';
import 'package:movie_app_1/auth/refresh_token/services/refresh_serv.dart';

final refreshServProvider = Provider<RefreshServ>((ref) {
  return RefreshServ(ref.read(dioProvider));
});

final refreshNotifierProvider =
    AsyncNotifierProvider.autoDispose<RefreshNotifier, LoginResponse?>(
      RefreshNotifier.new,
    );
