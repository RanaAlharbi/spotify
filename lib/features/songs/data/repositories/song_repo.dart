import 'package:clean_architecture_bloc_pattern/features/songs/data/datasources/songs_data_source.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/data/model/songs_model.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/domain/entities/song_entity.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/domain/repositories/songs_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: SongRepositoryDomain)
class SongsRepository implements SongRepositoryDomain {
  final SongsDataSource dataSource;

  SongsRepository({required this.dataSource});

  @override
  Future<List<SongEntity>> getSongs() async {
    final songs = await dataSource.getSongs();
    return songs;
  }

  @override
  Future<void> deleteSong(String id) async {
    await dataSource.deleteSong(id);
  }


 @override
  Future<List<SongEntity>> getSongsByGenre(String genre) async {
    if (genre == 'All') {
      return await getSongs();
    }
    return await dataSource.getSongsByGenre(genre);
  }
}
