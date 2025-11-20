import 'package:bloc/bloc.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/usecase/favorite_usecase.dart';
import 'package:clean_architecture_bloc_pattern/features/favorites/domain/entity/favorite_entity.dart';
import 'package:clean_architecture_bloc_pattern/core/injection.dart';
import 'package:equatable/equatable.dart';

part 'favorites_status.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesUseCase _useCase;

  FavoritesCubit(this._useCase) : super(FavoritesInitial());

  Future<void> loadFavorites(String userId) async {
    emit(FavoritesLoading());
    final result = await _useCase.getFavorites(userId);

    emit(FavoritesLoaded(result));
  }

  Future<void> addFavorite(String userId, String songId) async {
    await _useCase.addFavorite(userId, songId);
    await loadFavorites(userId);
  }

  Future<void> removeFavorite(String favoriteId, String userId) async {
    await _useCase.removeFavorite(favoriteId);
    await loadFavorites(userId);
  }
}
