import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';
import 'package:movie_app_1/local/storage_token.dart';

class LogoutNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> logOutUser() async {
    final storage =  StorageToken();
    state = AsyncLoading();
    try {
      final serv = ref.read(authServProvider);
      await serv.logout();
      await storage.logout();
      state = AsyncData(null);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
