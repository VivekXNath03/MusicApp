
import 'package:my_app/domain/usecases/song/get_playlist.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/presentation/home/bloc/play_list_state.dart';
import 'package:my_app/service_locator.dart';

class PlayListCubit extends Cubit<PlayListState> {
  PlayListCubit() : super(PlayListLoading());

  Future<void> getPlayList()async{
     var returnedSongs = await sl<GetPlaylistUseCase>().call(null);
     returnedSongs.fold(
       (failure) => emit(PlayListError(failure.toString())),
       (songs) => emit(PlayListLoaded(songs)),
     );
  }

}