import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';
import 'package:movie_app_1/favorite/models/favourite_respond_model.dart';
import 'package:movie_app_1/favorite/notifiers/addfavourite_notifier.dart';
import 'package:movie_app_1/favorite/notifiers/deletefavourite_notifier.dart';
import 'package:movie_app_1/favorite/notifiers/favourite_respond_notifier.dart';
import 'package:movie_app_1/favorite/services/favourite_serv.dart';

//add movies
final favServProvider = Provider<FavouriteServ>((ref) {
  return FavouriteServ(ref.read(dioProvider));
});

final addFavNotifierProvider =
    AsyncNotifierProvider<AddfavouriteNotifier, void>(AddfavouriteNotifier.new);
//add movies

//get movies
final getFavNotifierProvider =
    AsyncNotifierProvider<
      FavouriteRespondNotifier,
      List<FavouriteRespondModel>
    >(FavouriteRespondNotifier.new);
//get movies

//delete movies
final deleteNotifierProvider =
    AsyncNotifierProvider<DeletefavouriteNotifier, void>(
      DeletefavouriteNotifier.new,
    );
//delete movies
