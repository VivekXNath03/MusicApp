import 'package:my_app/domain/entities/song/song_entity.dart';

abstract class PlayListState {} 

class PlayListLoading extends PlayListState {}

class PlayListLoaded extends PlayListState {
  final List<SongEntity> songs;

  PlayListLoaded(this.songs);
}

class PlayListError extends PlayListState {
  final String message;

  PlayListError(this.message);
}