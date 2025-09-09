import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/common/bloc/favourite_button/cubit/favourite_button_state.dart';
import 'package:my_app/domain/usecases/song/addOrRemoveFavouriteSongUseCase.dart';
import 'package:my_app/domain/usecases/song/isSongFavouriteUseCase.dart';
import 'package:my_app/service_locator.dart';

class FavouriteButtonCubit extends Cubit<FavouriteButtonState>{
  FavouriteButtonCubit() : super(FavouriteButtonInitial());

  void updateFavouriteState(String songId) async {
    var result = await sl<AddOrRemoveFavouriteSongUseCase>().call(songId);
    result.fold(
      (error) => emit(FavouriteButtonError(error)),
      (_) async {
        
        var favResult = await sl<IsSongFavouriteUseCase>().call(songId);
        favResult.fold(
          (error) => emit(FavouriteButtonError(error.toString())),
          (isFavourite) => emit(FavouriteButtonUpdated(isFavourite: isFavourite)),
        );
      },
    );
  }
}

