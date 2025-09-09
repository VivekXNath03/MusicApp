import 'package:my_app/domain/usecases/song/get_news_songs.dart';
import 'package:my_app/presentation/home/bloc/news_songs_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/service_locator.dart';

class NewsSongsCubit extends Cubit<NewsSongsState> {
  NewsSongsCubit() : super(NewsSongsLoading());

  Future<void> getNewsSongs()async{
     var returnedSongs = await sl<GetNewsSongsUse>().call(null);
     returnedSongs.fold(
       (failure) => emit(NewsSongsError(failure.message)),
       (songs) => emit(NewsSongsLoaded(songs: songs)),
     );
  }

}