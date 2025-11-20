import 'package:clean_architecture_bloc_pattern/features/songs/domain/entities/song_entity.dart';

abstract class SongRepositoryDomain {
  Future<List<SongEntity>> getSongs();
  Future<void> deleteSong(String id);
  Future<List<SongEntity>> getSongsByGenre(String genre);
}