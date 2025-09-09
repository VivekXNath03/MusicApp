import 'package:dartz/dartz.dart';


import 'package:my_app/domain/repository/song/song_repository_impl.dart';

import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart';

class GetNewsSongsUse implements UseCase<Either, dynamic> {
  @override
  Future<Either> call(params) async {
    return await sl.call<SongRepositoryImpl>().getNewSongs();
    
  }
  
}