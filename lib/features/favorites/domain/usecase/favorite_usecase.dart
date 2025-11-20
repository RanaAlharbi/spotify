import 'package:clean_architecture_bloc_pattern/features/favorites/domain/entity/favorite_entity.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/repo/favorites_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class FavoritesUseCase {
  final FavoritesRepositoryDomain repo;

  FavoritesUseCase({required this.repo});

  Future<List<FavoriteEntity>> getFavorites(String userId) async {
    return await repo.getFavorites(userId);
  }

  Future<void> addFavorite(String userId, String songId) async {
    await repo.addFavorite(userId, songId);
  }

  Future<void> removeFavorite(String favoriteId) async {
    await repo.removeFavorite(favoriteId);
  }
}
