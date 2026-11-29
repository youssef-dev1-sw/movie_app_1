import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/favorite/models/favoritere_quest_model.dart';
import 'package:movie_app_1/favorite/providers/favourite_provider.dart';

class AddfavouriteNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> addToMyFav(FavoritereQuestModel body) async {
    state = AsyncLoading();
    try {
      final serv = ref.read(favServProvider);
      await serv.addToFavourite(body: body);
      state = AsyncData(null);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
