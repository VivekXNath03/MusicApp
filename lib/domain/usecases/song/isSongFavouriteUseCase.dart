import 'package:dartz/dartz.dart';


import 'package:my_app/domain/repository/song/song_repository_impl.dart';

import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart';

class IsSongFavouriteUseCase implements UseCase<Either, String> {
  @override
  Future<Either<Exception, bool>> call(String songId) async {
    try {
      final result = await sl.call<SongRepositoryImpl>().isSongFavourite(songId);
      return Right(result);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
  
}