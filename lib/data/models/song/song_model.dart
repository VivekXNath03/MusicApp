import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/domain/entities/song/song_entity.dart';

class SongModel {
  final String songId;
  final String title;
  final String artist;
  final num duration;
  final Timestamp releaseDate;
  final bool isFavourite;

  SongModel({
    required this.songId,
    required this.title,
    required this.artist,
    required this.duration,
    required this.releaseDate,
    this.isFavourite = false,
  });

  factory SongModel.fromJson(Map<String, dynamic> json) {
    return SongModel(
      songId: json['songId'] ?? '',
      title: json['title'] ?? '',
      artist: json['artist'] ?? '',
      duration: json['duration'] ?? 0,
      releaseDate: json['releaseDate'] ?? Timestamp.now(),
      isFavourite: json['isFavourite'] ?? false,
    );
  }

  SongEntity toEntity(String imageUrl, String audioUrl) {
    return SongEntity(
      songId: songId,
      isFavourite: isFavourite,
      title: title,
      artist: artist,
      duration: duration,
      releaseDate: releaseDate,
      imageUrl: imageUrl,
      audioUrl: audioUrl,
    );
  }
}


  

