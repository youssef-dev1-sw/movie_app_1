import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/favorite/providers/favourite_provider.dart';

class DeletefavouriteNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> deleteSpecMovie(String id) async {
    final serv = ref.read(favServProvider);
    await serv.deleteSpecMovie(id: 'eq.$id');
  }

  Future<void> deleteAllMovies(String userId) async {
    final serv = ref.read(favServProvider);
    await serv.deleteAllMovies(userId: 'eq.$userId');
  }
}
