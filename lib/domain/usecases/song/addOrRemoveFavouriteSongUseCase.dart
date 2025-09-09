
import 'package:dartz/dartz.dart';


import 'package:my_app/domain/repository/song/song_repository_impl.dart';

import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart';

class AddOrRemoveFavouriteSongUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call(String songId) async {
    return await sl.call<SongRepositoryImpl>().addOrRemoveFavouriteSong(songId);
  }
  
}