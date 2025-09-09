


abstract class GetFavoriteSongState{}

class GetFavoriteSongLoading extends GetFavoriteSongState{}

class GetFavoriteSongLoaded extends GetFavoriteSongState{
  final List favoriteSongs;
  GetFavoriteSongLoaded(this.favoriteSongs);
}

class GetFavoriteSongError extends GetFavoriteSongState{
  final String message;
  GetFavoriteSongError(this.message);
}