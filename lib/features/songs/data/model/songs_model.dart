import 'package:clean_architecture_bloc_pattern/features/songs/domain/entities/song_entity.dart';
import 'package:dart_mappable/dart_mappable.dart';


part 'songs_model.mapper.dart';

@MappableClass()
class SongModel extends SongEntity with SongModelMappable {
  const SongModel({
    required super.id,
    required super.title,
    required super.artist,
    super.audioUrl,
    super.album,
    @MappableField(key: 'cover_url') 
    super.coverUrl,
    super.genre, 
  });
}
