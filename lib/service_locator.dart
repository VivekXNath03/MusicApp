import 'package:get_it/get_it.dart';
import 'package:my_app/domain/repository/auth/auth_repository_impl.dart';
import 'package:my_app/data/repositoryImpl/song/song_repository.dart';
import 'package:my_app/data/sources/auth/auth_firebase_service.dart';
import 'package:my_app/data/sources/songs/songs_service.dart';
import 'package:my_app/data/repositoryImpl/auth/auth_repository.dart';
import 'package:my_app/domain/repository/song/song_repository_impl.dart';
import 'package:my_app/domain/usecases/auth/get_current_user_usecase.dart';
import 'package:my_app/domain/usecases/auth/signin_usecase.dart';
import 'package:my_app/domain/usecases/auth/signup_usecase.dart';
import 'package:my_app/domain/usecases/song/addOrRemoveFavouriteSongUseCase.dart';
import 'package:my_app/domain/usecases/song/get_favorite_song_usecase.dart';
import 'package:my_app/domain/usecases/song/get_news_songs.dart';
import 'package:my_app/domain/usecases/song/get_playlist.dart';
import 'package:my_app/domain/usecases/song/isSongFavouriteUseCase.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies()async{

  sl.registerSingleton<AuthFirebaseService>(AuthFireBaseServiceImpl());
  sl.registerSingleton<SongsFireBaseService>(SongFireBaseServiceImpl());
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<SongRepository>(SongRepositoryImpl());
  sl.registerSingleton<SongRepositoryImpl>(SongRepositoryImpl());
  sl.registerSingleton<SignupUsecase>(SignupUsecase());
  sl.registerSingleton<SigninUsecase>(SigninUsecase());
  sl.registerSingleton<GetNewsSongsUse>(GetNewsSongsUse());
  sl.registerSingleton<GetPlaylistUseCase>(GetPlaylistUseCase());
  sl.registerSingleton<AddOrRemoveFavouriteSongUseCase>(AddOrRemoveFavouriteSongUseCase());
  sl.registerSingleton<IsSongFavouriteUseCase>(IsSongFavouriteUseCase());
  sl.registerSingleton<GetCurrentUserUsecase>(GetCurrentUserUsecase());
  sl.registerSingleton<GetFavoriteSongUsecase>(GetFavoriteSongUsecase());


}   