

import 'package:clean_architecture_bloc_pattern/features/favorites/data/datasorce/favorites_data_source.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/entity/favorite_entity.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/repo/favorites_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: FavoritesRepositoryDomain)
class FavoritesRepository implements FavoritesRepositoryDomain {
  final FavoritesDataSource dataSource;

  FavoritesRepository({required this.dataSource});

  @override
  Future<void> addFavorite(String userId, String songId) async {
    await dataSource.addFavorite(userId, songId);
  }

  @override
  Future<List<FavoriteEntity>> getFavorites(String userId) async {
    return await dataSource.getFavorites(userId);
  }

  @override
  Future<void> removeFavorite(String favoriteId) async {
    await dataSource.removeFavorite(favoriteId);
  }
}
