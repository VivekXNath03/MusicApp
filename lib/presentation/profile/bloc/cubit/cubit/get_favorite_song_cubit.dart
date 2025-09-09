import 'package:bloc/bloc.dart';
import 'package:my_app/domain/usecases/song/get_favorite_song_usecase.dart';

import 'package:my_app/presentation/profile/bloc/cubit/cubit/get_favorite_song_state.dart';
import 'package:my_app/service_locator.dart';



class GetFavoriteSongCubit extends Cubit<GetFavoriteSongState> {
  GetFavoriteSongCubit() : super(GetFavoriteSongLoading());

  void fetchFavoriteSongs() async {
    try {
      emit(GetFavoriteSongLoading());

     final favoriteSongs = await sl<GetFavoriteSongUsecase>().call(null);

      emit(GetFavoriteSongLoaded(favoriteSongs as List));
    } catch (e) {
      emit(GetFavoriteSongError("Failed to fetch favorite songs"));
    }
  }


}
