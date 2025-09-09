import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';

import 'package:my_app/presentation/song_player/bloc/song_player_state.dart';

class SongPlayerCubit extends Cubit<SongPlayerState> {

   AudioPlayer audioPlayer = AudioPlayer(); 
  Duration songDuration = Duration.zero; 
  Duration songPosition = Duration.zero;
  bool isPlaying = false;

  SongPlayerCubit() : super(SongPlayerLoading()){

    audioPlayer.positionStream.listen((position){
      songPosition = position;
      updateSongPlayer();
    });

    audioPlayer.durationStream.listen((duration){
      if(duration != null){
        songDuration = duration;
        updateSongPlayer();
      }
    });

    audioPlayer.playerStateStream.listen((state) {
      isPlaying = state.playing;
      updateSongPlayer();
    });

  }

  void updateSongPlayer(){
    emit(
      SongPlayerLoaded()
    );
  }

 

  Future<void> loadSong(String url) async {
    try {
      emit(SongPlayerLoading());
      await audioPlayer.setUrl(url);
      emit(SongPlayerLoaded());
    } catch (e) {
      emit(SongPlayerError("Failed to load song"));
    }
  }

  void playOrPause(){
    if(audioPlayer.playing){ 
      audioPlayer.pause();
    } else {
      audioPlayer.play();
    }
    // isPlaying will be updated by playerStateStream
  }

  @override
  Future<void> close() {
    audioPlayer.dispose();
    return super.close();
  }

  void seekTo(Duration duration) {
    audioPlayer.seek(duration);
  }

}
