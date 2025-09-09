class SongEntity {
  final String songId;
  final String title;
  final String artist;
  final num duration;
  final dynamic releaseDate; 
  final String imageUrl;
  final String audioUrl; 
  final bool isFavourite;

  SongEntity(  { 
    required this.songId,
    required this.title,
    required this.artist,
    required this.duration,
    required this.releaseDate,
    required this.imageUrl,
    required this.audioUrl, 
    required this.isFavourite,
  });

  SongEntity copyWith({bool? isFavourite}) {
    return SongEntity(
      songId: songId,
      title: title,
      artist: artist,
      duration: duration,
      releaseDate: releaseDate,
      imageUrl: imageUrl,
      audioUrl: audioUrl,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }
}