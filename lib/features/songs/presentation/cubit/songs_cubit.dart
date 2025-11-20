import 'package:bloc/bloc.dart';
import 'package:clean_architecture_bloc_pattern/core/injection.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/domain/usecase/song_use_case.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/presentation/cubit/songs_states.dart';

class SongsCubit extends Cubit<SongsState> {
  final SongUseCase useCase;
  String selectedGenre = 'All';

  SongsCubit()
      : useCase = getIt<SongUseCase>(),
        super(SongsInitial());

  Future<void> loadSongs({String genre = 'All'}) async {
    emit(SongsLoading());
    try {
      selectedGenre = genre;
      final res = await useCase.getSongsByGenre(genre);
      emit(SongsLoaded(res));
    } catch (e) {
      emit(SongsError(e.toString()));
    }
  }

  Future<void> deleteSong(String id) async {
    try {
      await useCase.deleteSong(id: id);
      await loadSongs(genre: selectedGenre);
    } catch (e) {
      emit(SongsError(e.toString()));
    }
  }
}
