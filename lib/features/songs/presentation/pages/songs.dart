import 'package:clean_architecture_bloc_pattern/core/injection.dart';
import 'package:clean_architecture_bloc_pattern/core/router/router.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/domain/usecases/auth_use_case.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/presentation/cubit/songs_cubit.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/presentation/cubit/songs_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SongsPage extends StatelessWidget {
  final String userId;
  const SongsPage({super.key, required this.userId});

  final List<String> genres = const [
    'All',
    'Pop',
    'Classical',
    'Arabic',
    'Kids',
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SongsCubit()..loadSongs()),
        BlocProvider(
          create: (_) => FavoritesCubit(getIt())..loadFavorites(userId),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async {
                await getIt<AuthUseCase>().signOut();
                router.go('/signIn');
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // شريط اختيار النوع
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              child: BlocBuilder<SongsCubit, SongsState>(
                builder: (context, state) {
                  final cubit = context.read<SongsCubit>();
                  return Row(
                    children: genres.map((genre) {
                      bool isSelected = cubit.selectedGenre == genre;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(
                            genre,
                            style: const TextStyle(color: Colors.white),
                          ),
                          selectedColor: const Color(0xFF1ED760),
                          backgroundColor: Colors.grey.shade800,
                          selected: isSelected,
                          onSelected: (_) => cubit.loadSongs(genre: genre),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          
            Expanded(
              child: BlocBuilder<SongsCubit, SongsState>(
                builder: (context, state) {
                  if (state is SongsLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF1ED760),
                      ),
                    );
                  }

                  if (state is SongsError) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    });
                    return const SizedBox.shrink();
                  }

                  if (state is SongsLoaded) {
                    if (state.songs.isEmpty) {
                      return const Center(
                        child: Text(
                          "No Songs Found",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: state.songs.length,
                      itemBuilder: (context, index) {
                        final song = state.songs[index];
                        final coverUrl = song.coverUrl;

                        return Card(
                          color: Colors.grey.shade900,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(8),
                            leading: (coverUrl != null && coverUrl.isNotEmpty)
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      coverUrl,
                                      width: 70,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              width: 50,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                color: const Color.fromARGB(
                                                  255,
                                                  121,
                                                  123,
                                                  122,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: const Icon(
                                                Icons.music_note,
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                    ),
                                  )
                                : Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                        255,
                                        121,
                                        123,
                                        122,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.music_note,
                                      color: Colors.white,
                                    ),
                                  ),
                            title: Text(
                              song.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              song.artist,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                            trailing:
                                BlocBuilder<FavoritesCubit, FavoritesState>(
                                  builder: (context, favState) {
                                    bool isFavorite = false;
                                    if (favState is FavoritesLoaded) {
                                      isFavorite = favState.favorites.any(
                                        (f) => f.songId == song.id,
                                      );
                                    }

                                    return IconButton(
                                      icon: Icon(
                                        isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isFavorite
                                            ? Colors.red
                                            : Colors.grey,
                                      ),
                                      onPressed: () {
                                        final favCubit = context
                                            .read<FavoritesCubit>();
                                        if (isFavorite) {
                                          final favorite =
                                              (favState as FavoritesLoaded)
                                                  .favorites
                                                  .firstWhere(
                                                    (f) => f.songId == song.id,
                                                  );
                                          favCubit.removeFavorite(
                                            favorite.id,
                                            userId,
                                          );
                                        } else {
                                          favCubit.addFavorite(userId, song.id);
                                        }
                                      },
                                    );
                                  },
                                ),
                          ),
                        );
                      },
                    );
                  }

                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF1ED760)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
