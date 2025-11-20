import 'package:clean_architecture_bloc_pattern/features/favorites/data/model/favorite_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class FavoritesDataSource {
  Future<List<FavoriteModel>> getFavorites(String userId);
  Future<void> addFavorite(String userId, String songId);
  Future<void> removeFavorite(String favoriteId);
}

@LazySingleton(as: FavoritesDataSource)
class DatabaseFavoritesDataSource implements FavoritesDataSource {
  final SupabaseClient supabase;

  DatabaseFavoritesDataSource({required this.supabase});

  @override
  Future<void> addFavorite(String userId, String songId) async {
    await supabase.from('favorites').insert({
      'user_id': userId,
      'song_id': songId,
    });
  }

  @override
  Future<List<FavoriteModel>> getFavorites(String userId) async {
 final result = await supabase
    .from('favorites')
    .select(
      'id, user_id, song_id, created_at, songs(id, title, artist, cover_url)',
    )
    .eq('user_id', userId)
    .order('created_at', ascending: false);

 return (result as List)
    .map((e) => FavoriteModelMapper.fromMap({
          'id': e['id'],
          'user_id': e['user_id'],
          'song_id': e['song_id'],
          'created_at': e['created_at'],
          'title': e['songs']['title'],
          'artist': e['songs']['artist'],
          'coverUrl': e['songs']['cover_url'],
        }))
    .toList();
  }

  @override
  Future<void> removeFavorite(String favoriteId) async {
    await supabase.from('favorites').delete().eq('id', favoriteId);
  }
}
