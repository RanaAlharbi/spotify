import 'package:clean_architecture_bloc_pattern/features/songs/domain/entities/song_entity.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/domain/repositories/songs_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SongUseCase {
  final SongRepositoryDomain songRepo;

  SongUseCase({required this.songRepo});

  Future<List<SongEntity>> getAllSongs() async {
    return await songRepo.getSongs();
  }
  Future<void> deleteSong({required String id}) async {
    await songRepo.deleteSong(id);
  }
  
   Future<List<SongEntity>> getSongsByGenre(String genre) async{
    return await songRepo.getSongsByGenre(genre);
   }
}
