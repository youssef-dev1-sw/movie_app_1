import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/favorite/models/favourite_respond_model.dart';
import 'package:movie_app_1/favorite/providers/favourite_provider.dart';

class FavouriteRespondNotifier
    extends AsyncNotifier<List<FavouriteRespondModel>> {
  @override
  FutureOr<List<FavouriteRespondModel>> build() async {
    return await getMoviesUser();
  }

  Future<List<FavouriteRespondModel>> getMoviesUser() async {
    state = AsyncLoading();
    try {
      final serv = ref.read(favServProvider);
      final respond = await serv.getAllFavourite();
      state = AsyncData(respond);
      return respond;
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
