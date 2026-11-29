import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/models/login_request.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';
import 'package:movie_app_1/handle/error_handle.dart';
import 'package:movie_app_1/local/storage_token.dart';

class LoginNotifier extends AsyncNotifier<LoginResponse?> {
  @override
  FutureOr<LoginResponse?> build() {
    return null;
  }

  Future<LoginResponse?> loginUser(LoginRequest body) async {
    state = AsyncLoading();
    try {
      final storage = StorageToken();
      final serv = ref.read(authServProvider);
      final respond = await serv.login(body: body);
      print('USER ID FROM SUPABASE: ${respond.user.id}');
      await storage.saveToken(respond.access_token, respond.refresh_token);
      await storage.saveIdUser(respond.user.id);
      print('USER ID FROM STORAGE: ${await storage.getIdUser()}');
      state = AsyncData(respond);
    } on DioException catch (e, stackTrace) {
      final exception = ErrorHandle.handle(e);
      state = AsyncValue.error(exception, stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
