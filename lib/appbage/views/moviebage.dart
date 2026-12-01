import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:movie_app_1/appbage/providers/movies_provider.dart';
import 'package:movie_app_1/appbage/views/moviesinfo.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';
import 'package:movie_app_1/auth/views/login_bage.dart';

import 'package:movie_app_1/favorite/models/favoritere_quest_model.dart';
import 'package:movie_app_1/favorite/providers/favourite_provider.dart';
import 'package:movie_app_1/favorite/views/favourite_bage.dart';
import 'package:movie_app_1/local/storage_token.dart';

class Moviebage extends ConsumerStatefulWidget {
  const Moviebage({super.key});

  @override
  ConsumerState<Moviebage> createState() => _MoviebageState();
}

class _MoviebageState extends ConsumerState<Moviebage> {
  @override
  Widget build(BuildContext context) {
    final movieState = ref.watch(moviesNotifierProvider);
    final logoutState = ref.watch(logOutNotifierProvider);
    final favouriteState = ref.watch(addFavNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101014),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'CINEMA',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 23,
          ),
        ),
        centerTitle: true,
        actions: [
          // Favorites button
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavouriteBage()),
              );
            },
            icon: const Icon(Icons.favorite, color: Colors.redAccent, size: 25),
            tooltip: 'My Favorites',
          ),

          // Logout button
          logoutState.isLoading
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.redAccent,
                      strokeWidth: 2,
                    ),
                  ),
                )
              : IconButton(
                  onPressed: () async {
                    try {
                      await ref
                          .read(logOutNotifierProvider.notifier)
                          .logOutUser();

                      if (!context.mounted) return;

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                        (route) => false,
                      );
                    } catch (e) {
                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Logout failed: $e')),
                      );
                    }
                  },
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  tooltip: 'Logout',
                ),
        ],
      ),

      body: movieState.when(
        data: (movies) {
          if (movies.isEmpty) {
            return const Center(
              child: Text(
                'No movies found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
              childAspectRatio: 0.53,
            ),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];

              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1D1D24),
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            movie.poster_url,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey,
                                child: const Icon(Icons.movie),
                              );
                            },
                          ),

                          Positioned(
                            top: 10,
                            right: 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    movie.rating.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      flex: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 7),

                            Expanded(
                              child: Text(
                                movie.overview,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 11,
                                  height: 1.4,
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 35,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => Moviesinfo(
                                              trailerLink: movie.trailer_url,
                                            ),
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.play_arrow,
                                        size: 18,
                                      ),
                                      label: const Text(
                                        'Watch Trailer',
                                        style: TextStyle(fontSize: 10),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.redAccent,
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 5),

                                SizedBox(
                                  height: 35,
                                  width: 38,
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: favouriteState.isLoading
                                        ? null
                                        : () async {
                                            try {
                                              final storage = StorageToken();
                                              final userId = await storage
                                                  .getIdUser();

                                              if (userId == null) {
                                                throw Exception(
                                                  'User ID not found',
                                                );
                                              }

                                              final body = FavoritereQuestModel(
                                                user_id: userId,
                                                movie_id: movie.id,
                                              );

                                              final result = await ref
                                                  .read(
                                                    addFavNotifierProvider
                                                        .notifier,
                                                  )
                                                  .addToMyFav(
                                                    userId,
                                                    movie.id,
                                                    body,
                                                  );

                                              if (result) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          'This movie is already added ❤️',
                                                        ),
                                                      ),
                                                    );
                                              } else {
                                                ref.invalidate(
                                                  getFavNotifierProvider,
                                                );

                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      'Added to favorites ❤️',
                                                    ),
                                                    backgroundColor:
                                                        Colors.green,
                                                  ),
                                                );
                                              }

                                              if (!context.mounted) return;

                                              // ScaffoldMessenger.of(
                                              //   context,
                                              // ).showSnackBar(
                                              //   const SnackBar(
                                              //     content: Text(
                                              //       'Added to favorites ❤️',
                                              //     ),
                                              //     backgroundColor: Colors.green,
                                              //   ),
                                              // );
                                            } catch (e) {
                                              if (!context.mounted) return;

                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Failed to add favorite: $e',
                                                  ),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                            }
                                          },
                                    icon: const Icon(
                                      Icons.favorite_border,
                                      color: Colors.redAccent,
                                      size: 23,
                                    ),
                                    style: IconButton.styleFrom(
                                      backgroundColor: const Color(0xff302027),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: Colors.redAccent),
        ),
        error: (error, stackTrace) => Center(
          child: Text(
            'Something went wrong:\n$error',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
