import 'package:clean_architecture_bloc_pattern/features/songs/domain/entities/song_entity.dart';
import 'package:equatable/equatable.dart';

abstract class SongsState extends Equatable {
  const SongsState();

  @override
  List<Object?> get props => [];
}

class SongsInitial extends SongsState {}

class SongsLoading extends SongsState {}

class SongsLoaded extends SongsState {
  final List<SongEntity> songs;

  const SongsLoaded(this.songs);

  @override
  List<Object?> get props => [songs];
}

class SongsError extends SongsState {
  final String message;

  const SongsError(this.message);

  @override
  List<Object?> get props => [message];
}
