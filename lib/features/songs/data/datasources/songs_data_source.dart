import 'package:clean_architecture_bloc_pattern/features/songs/data/model/songs_model.dart';
import 'package:clean_architecture_bloc_pattern/features/songs/domain/entities/song_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


abstract class SongsDataSource {
  Future<List<SongModel>> getSongs();
  Future<void> deleteSong(String id);
  Future<List<SongEntity>> getSongsByGenre(String genre); 
}


@LazySingleton(as: SongsDataSource)
class DatabaseSongsDataSource implements SongsDataSource {
  final SupabaseClient supabase;

  DatabaseSongsDataSource({required this.supabase});

 

  @override
  Future<void> deleteSong(String id) async {
    await supabase.from('songs').delete().eq('id', id);
  }

  @override
  Future<List<SongModel>> getSongs() async {
    final songs = await supabase
        .from('songs')
        .select()
        .order('created_at', ascending: false);
       
    return (songs as List)
        .map((e) => SongModelMapper.fromMap(Map<String, dynamic>.from(e)))
        .toList();    
  }

  @override
  Future<List<SongEntity>> getSongsByGenre(String genre) async {
    final result = await supabase
        .from('songs')
        .select()
        .eq('genre', genre) 
        .order('created_at', ascending: false);
    return (result as List)
        .map((e) => SongModelMapper.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
  

}
