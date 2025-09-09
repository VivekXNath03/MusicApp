import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_app/domain/usecases/song/isSongFavouriteUseCase.dart';
import 'package:my_app/service_locator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:my_app/data/models/song/song_model.dart';
import 'package:my_app/domain/entities/song/song_entity.dart';

abstract class SongsFireBaseService {
  Future<Either<String, List<SongEntity>>> getNewSongs();
  Future<Either<String, List<SongEntity>>> getPlayList();
  Future<Either<String, String>> addOrRemoveFavouriteSong(String songId);
  Future<Either<String, bool>> isSongFavourite(String songId);
  Future<Either<String, List<SongEntity>>> getUserFavouriteSongs();
}

class SongFireBaseServiceImpl implements SongsFireBaseService {
  final SupabaseClient supabase = Supabase.instance.client;
  final String imageBucket = 'article_images1';
  final String audioBucket = 'Music';

  String normalizeFileName(String artist, String title, String ext) {
    return '${artist}_$title.$ext'
        .replaceAll(RegExp(r'[^a-zA-Z0-9.]'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .toLowerCase()
        .trim();
  }

  Future<bool> _fileExists(String bucket, String fileName) async {
    final files = await supabase.storage.from(bucket).list(path: '');
    return files.any((f) => f.name.toLowerCase() == fileName.toLowerCase());
  }

  Future<SongEntity> _buildSongEntity(SongModel songModel) async {
    final rawImageFileName =
        normalizeFileName(songModel.artist, songModel.title, 'jpg');
    final rawAudioFileName =
        normalizeFileName(songModel.artist, songModel.title, 'mp3');

    final encodedImageFileName = Uri.encodeFull(rawImageFileName);
    final encodedAudioFileName = Uri.encodeFull(rawAudioFileName);

    final imageUrl =
        supabase.storage.from(imageBucket).getPublicUrl(encodedImageFileName);
    final audioUrl =
        supabase.storage.from(audioBucket).getPublicUrl(encodedAudioFileName);

    return songModel.toEntity(imageUrl, audioUrl);
  }

  @override
  Future<Either<String, List<SongEntity>>> getNewSongs() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('Songs')
          .orderBy('releaseDate', descending: true)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return Left('No songs found in Firestore');
      }

      final isSongFavouriteUseCase = sl<IsSongFavouriteUseCase>();

      final songs = await Future.wait(querySnapshot.docs.map((doc) async {
        final songId = doc.id;
        final songModel =
            SongModel.fromJson({...doc.data(), 'songId': songId});
        final songEntity = await _buildSongEntity(songModel);

        final favResult = await isSongFavouriteUseCase.call(songId);
        bool isFav = favResult.fold((l) => false, (r) => r == true);

        return songEntity.copyWith(isFavourite: isFav);
      }));

      return Right(songs);
    } catch (e, stackTrace) {
      print('[SongsService] Error fetching new songs: $e');
      print(stackTrace);
      return Left('Error fetching new songs: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, List<SongEntity>>> getPlayList() async {
    try {
      final data = await FirebaseFirestore.instance
          .collection('Songs')
          .orderBy('releaseDate', descending: true)
          .get();

      if (data.docs.isEmpty) {
        return Left('No songs found in Firestore');
      }

      final songs = await Future.wait(data.docs.map((doc) async {
        final songId = doc.id;
        final songModel =
            SongModel.fromJson({...doc.data(), 'songId': songId});
        return await _buildSongEntity(songModel);
      }));

      return Right(songs);
    } catch (e, stackTrace) {
      print('[SongsService] Error fetching playlist: $e');
      print(stackTrace);
      return Left('Error fetching playlist: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, String>> addOrRemoveFavouriteSong(String songId) async {
    if (songId.isEmpty) {
      return Left('Invalid songId: cannot be empty');
    }

    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firestore = FirebaseFirestore.instance;

      var currentUser = firebaseAuth.currentUser;
      if (currentUser == null) {
        return Left("User not logged in");
      }

      String uid = currentUser.uid;
      final userRef = firestore.collection("Users").doc(uid);

      // Ensure user doc exists
      await userRef.set({'uid': uid}, SetOptions(merge: true));

      final userDoc = await userRef.get();
      List favourites = userDoc.data()?['favourites'] ?? [];

      final exists = favourites.any((fav) => fav['songId'] == songId);

      if (!exists) {
        // Fetch song details
        // Inside addOrRemoveFavouriteSong:
final songDoc = await firestore.collection('Songs').doc(songId).get();
if (!songDoc.exists) {
  return Left("Song not found in Songs collection");
}

final rawData = songDoc.data()!;

// 🔹 Convert Firestore Timestamp → DateTime if needed
if (rawData['releaseDate'] is Timestamp) {
  rawData['releaseDate'] = (rawData['releaseDate'] as Timestamp).toDate();
}

final songModel = SongModel.fromJson({...rawData, 'songId': songId});
final songEntity = await _buildSongEntity(songModel);
final favSongData = {
  'songId': songEntity.songId,
  'title': songEntity.title,
  'artist': songEntity.artist,
  'duration': songEntity.duration,
  'releaseDate': Timestamp.fromDate(songEntity.releaseDate), // always Timestamp
  'imageUrl': songEntity.imageUrl,
  'audioUrl': songEntity.audioUrl,
  'addedAt': FieldValue.serverTimestamp(),
};

await userRef.update({
  'favourites': FieldValue.arrayUnion([favSongData])
});


        return Right("Added to favourites");
      } else {
        final songToRemove =
            favourites.firstWhere((fav) => fav['songId'] == songId);
        await userRef.update({
          'favourites': FieldValue.arrayRemove([songToRemove])
        });

        return Right("Removed from favourites");
      }
    } catch (e) {
      print('[SongsService] Error adding/removing favourite song: $e');
      return Left('Error adding/removing favourite song: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, bool>> isSongFavourite(String songId) async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firestore = FirebaseFirestore.instance;

      var currentUser = firebaseAuth.currentUser;
      if (currentUser == null) {
        return Left("User not logged in");
      }

      String uid = currentUser.uid;
      final userDoc =
          await firestore.collection("Users").doc(uid).get();

      final favourites = userDoc.data()?['favourites'] ?? [];
      final exists = favourites.any((fav) => fav['songId'] == songId);

      return Right(exists);
    } catch (e) {
      print('[SongsService] Error checking if song is favourite: $e');
      return Left('Error checking if song is favourite: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, List<SongEntity>>> getUserFavouriteSongs() async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      var currentUser = firebaseAuth.currentUser;
      if (currentUser == null) {
        return Left("User not logged in");
      }

      String uid = currentUser.uid;
      final userDoc = await FirebaseFirestore.instance
          .collection("Users")
          .doc(uid)
          .get();

      final favourites = userDoc.data()?['favourites'] ?? [];

      if (favourites.isEmpty) {
        return Left("No favourite songs found");
      }

      final songs = favourites.map<SongEntity>((data) {
  DateTime releaseDate;

  final rawDate = data['releaseDate'];
  if (rawDate is Timestamp) {
    releaseDate = rawDate.toDate();
  } else if (rawDate is DateTime) {
    releaseDate = rawDate;
  } else {
    releaseDate = DateTime.now(); // fallback
  }

  return SongEntity(
    songId: data['songId'],
    title: data['title'],
    artist: data['artist'],
    duration: data['duration'],
    releaseDate: releaseDate,
    imageUrl: data['imageUrl'],
    audioUrl: data['audioUrl'],
    isFavourite: true,
  );
}).toList();


      return Right(songs);
    } catch (e) {
      print('[SongsService] Error fetching user favourite songs: $e');
      return Left('Error fetching user favourite songs: ${e.toString()}');
    }
  }
}
