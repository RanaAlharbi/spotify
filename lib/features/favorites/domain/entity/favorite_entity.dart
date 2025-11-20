import 'package:equatable/equatable.dart';

class FavoriteEntity extends Equatable {
  final String id;
  final String userId;
  final String songId;
  final DateTime? createdAt;
  final String? artist;  
  final String? title;
  final String? coverUrl;
  

  const FavoriteEntity({
    required this.id,
    required this.userId,
    required this.songId,
    this.createdAt,
    this.artist,
    this.title,
    this.coverUrl,
  });

  @override
  List<Object?> get props => [id, userId, songId, createdAt, artist, title];
}
