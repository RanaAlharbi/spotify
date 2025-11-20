
import 'package:equatable/equatable.dart';

class SongEntity extends Equatable  {
  final String id;
  final String title;
  final String artist;
  final String? album;
  final String? coverUrl;
  final String?audioUrl;
  final String? genre;

  const SongEntity({
    required this.id,
    required this.title,
    required this.artist,
    this.album,
    this.coverUrl,
    required this.audioUrl,
    this.genre,
  });
  
  @override

  List<Object?> get props => [id,title, artist, album, coverUrl, audioUrl,genre];
}