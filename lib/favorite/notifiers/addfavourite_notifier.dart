import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/favorite/models/favoritere_quest_model.dart';
import 'package:movie_app_1/favorite/providers/favourite_provider.dart';

class AddfavouriteNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<bool> addToMyFav(
    String userId,
    int movieId,
    FavoritereQuestModel body,
  ) async {
    state = AsyncLoading();
    try {
      final serv = ref.read(favServProvider);
      final respond = await serv.searchInFav(userId: 'eq.$userId', movieId: 'eq.$movieId');
      
      if (respond.isEmpty) {
        await serv.addToFavourite(body: body);
      state = const AsyncData(null);
      return false;
      }else{
        state = const AsyncData(null);
        return true;

      }
    } catch (e, stackTrace) {
       state = AsyncError(e, stackTrace);
       rethrow;
    }
  }

  // Future<void> addToMyFav(FavoritereQuestModel body) async {
  //   state = AsyncLoading();
  //   try {
  //     final serv = ref.read(favServProvider);
  //     await serv.addToFavourite(body: body);
  //     state = AsyncData(null);
  //   } catch (e, stackTrace) {
  //     state = AsyncValue.error(e, stackTrace);
  //     rethrow;
  //   }
  // }
}
