
import 'package:dartz/dartz.dart';
import 'package:my_app/data/repositoryImpl/song/song_repository.dart';
import 'package:my_app/data/sources/songs/songs_service.dart';
import 'package:my_app/service_locator.dart';

class SongRepositoryImpl  implements SongRepository{
  @override
  Future<Either> getNewSongs()async {
    return  await sl<SongsFireBaseService>().getNewSongs();
  }
  
  @override
  Future<Either> getPlayList() async {
    return await sl<SongsFireBaseService>().getPlayList();
    
  }
  
  @override
  Future<Either> addOrRemoveFavouriteSong(String songId) {
    return sl<SongsFireBaseService>().addOrRemoveFavouriteSong(songId);
  }
  
  @override
  Future<bool> isSongFavourite(String songId) async {
    final result = await sl<SongsFireBaseService>().isSongFavourite(songId);
    return result.fold(
      (error) {
        print('[SongRepository] Error checking if song is favourite: $error');
        return false;
      },
      (isFavourite) => isFavourite,
    );
  }
  
  @override
  Future<Either> getUserFavouriteSongs() async {
    return await sl<SongsFireBaseService>().getUserFavouriteSongs();
  }
}  