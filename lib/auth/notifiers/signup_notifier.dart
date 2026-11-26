import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/models/login_request.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';

class SignupNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> signUpUser(LoginRequest body) async {
    state = AsyncLoading();

    try {
      final serv = ref.read(authServProvider);
      final respond = await serv.signUp(body: body);
      state = AsyncData(respond);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
