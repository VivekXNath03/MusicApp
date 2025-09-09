import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/common/widgets/appbar/basic_app_bar.dart';
import 'package:my_app/common/widgets/buttons/favourite_button.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';
import 'package:my_app/domain/entities/song/song_entity.dart';
import 'package:my_app/presentation/song_player/bloc/song_player_cubit.dart';
import 'package:my_app/presentation/song_player/bloc/song_player_state.dart';

class SongPlayerPage extends StatelessWidget {
  final SongEntity songEntity;
  const SongPlayerPage({super.key, required this.songEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        title: Text("Now playing", style: TextStyle(fontSize: 18)),
        action: IconButton(
          onPressed: () {},
          icon: Icon(Icons.more_vert_rounded),
        ),
      ),
      body: BlocProvider(
        create: (context) => SongPlayerCubit()..loadSong(songEntity.audioUrl),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(child: _songCover(context)),
              SizedBox(height: 30),
              _songDetails(songEntity),
              SizedBox(height: 30),
              _songPlayer(context),
              SizedBox(height: 30),
              
              BlocBuilder<SongPlayerCubit, SongPlayerState>(
                buildWhen: (previous, current) => true,
                builder: (context, state) {
                  final cubit = context.watch<SongPlayerCubit>();
                  final isPlaying = cubit.isPlaying;
                  return GestureDetector(
                    onTap: () => cubit.playOrPause(),
                    child: Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                      child: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  );
                },
              )

            ],
          ),
        ),
      ),
    );
  }

  Widget _songCover(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.width * 0.8,
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(songEntity.imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _songDetails(SongEntity songs) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              songEntity.title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              songEntity.artist,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
        FavouriteButton(song: songs)
      ],
    );
  }

  Widget _songPlayer(BuildContext context){
    return BlocBuilder<SongPlayerCubit, SongPlayerState>(
      builder: (context, state) {
        if (state is SongPlayerLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is SongPlayerLoaded) {
          final cubit = context.read<SongPlayerCubit>();
          final duration = cubit.songDuration.inSeconds;
          final position = cubit.songPosition.inSeconds;
          if (duration == 0) {
            return Center(child: Text("Audio duration is zero or not loaded."));
          }
          return Column(
            children: [
              Slider(
                value: position.clamp(0, duration).toDouble(),
                min: 0.0,
                max: duration.toDouble(),
                onChanged: (value) {
                  cubit.seekTo(Duration(seconds: value.toInt()));
                },
              ),
              Text("${_formatDuration(Duration(seconds: position))} / ${_formatDuration(Duration(seconds: duration))}", style: TextStyle(fontSize: 14)),
            ],
          );
        } else {
          return Center(child: Text("Error loading song"));
        }
      },
    );
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }


}
