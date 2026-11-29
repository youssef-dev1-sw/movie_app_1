import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/appbage/models/movies_model.dart';
import 'package:movie_app_1/appbage/providers/movies_provider.dart';

class MoviesNotifier extends AsyncNotifier<List<MoviesModel>> {
  @override
  FutureOr<List<MoviesModel>> build() async {
    return await getMoviesUser();
  }

  Future<List<MoviesModel>> getMoviesUser() async {
    state = AsyncLoading();
    try {
      final serv = ref.read(moviesServProvider);
      final respond = await serv.getMovies();
      state = AsyncData(respond);
      return respond;
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      rethrow;
    }
  }
}
