import 'dart:async';

import 'package:flutter_riverpod/experimental/persist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/models/login_response.dart';
import 'package:movie_app_1/auth/refresh_token/models/refresh_model.dart';
import 'package:movie_app_1/auth/refresh_token/providers/refresh_provider.dart';
import 'package:movie_app_1/local/storage_token.dart';

class RefreshNotifier extends AsyncNotifier<LoginResponse?> {
  @override
  FutureOr<LoginResponse?> build() {
    return null;
  }

  Future<LoginResponse?> refreshItNow()async{
    state = AsyncLoading();
    try {
      final storage =  StorageToken();
      final refreshToken = await storage.getRefreshToken();
      final body = RefreshRequestModel(refresh_token: '$refreshToken');
      final serv=  ref.read(refreshServProvider);
      
      final respond = await serv.newRefreshToken(body: body);
      await storage.saveToken(respond.access_token, respond.refresh_token);

      state = AsyncData(respond);
      return respond;
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
  
}