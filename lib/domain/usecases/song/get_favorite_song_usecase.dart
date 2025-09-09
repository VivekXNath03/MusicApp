  import 'package:dartz/dartz.dart';
import 'package:my_app/data/repositoryImpl/song/song_repository.dart';

import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart';

class GetFavoriteSongUsecase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call(dynamic params) async {
    return await sl<SongRepository>().getUserFavouriteSongs();
  }

}