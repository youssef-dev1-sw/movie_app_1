import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/appbage/models/movies_model.dart';
import 'package:movie_app_1/appbage/notifiers/movies_notifier.dart';
import 'package:movie_app_1/appbage/services/movie_serv.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';

final moviesServProvider = Provider<MovieServ>((ref) {
  return MovieServ(ref.read(dioProvider));
});

final moviesNotifierProvider =
    AsyncNotifierProvider<MoviesNotifier,List<MoviesModel> >(MoviesNotifier.new);
