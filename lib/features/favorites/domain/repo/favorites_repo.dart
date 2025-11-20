
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/entity/favorite_entity.dart';

abstract class FavoritesRepositoryDomain {
  Future<List<FavoriteEntity>> getFavorites(String userId);
  Future<void> addFavorite(String userId, String songId);
  Future<void> removeFavorite(String favoriteId);
}
