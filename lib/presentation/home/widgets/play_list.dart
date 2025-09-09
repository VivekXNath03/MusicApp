import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/common/widgets/buttons/favourite_button.dart';
import 'package:my_app/domain/entities/song/song_entity.dart';
import 'package:my_app/presentation/home/bloc/play_list_cubit.dart';
import 'package:my_app/presentation/home/bloc/play_list_state.dart';
import 'package:my_app/presentation/song_player/pages/song_player.dart';

class PlayList extends StatelessWidget {
  const PlayList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PlayListCubit()..getPlayList(),
      child: BlocBuilder<PlayListCubit, PlayListState>(
        builder: (context, state) {
          if (state is PlayListLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PlayListLoaded) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Playlist', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text("See More", style: TextStyle(fontWeight: FontWeight.w300, fontSize: 12, color: Color(0xffC6C6C6))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _songs(state.songs),
                ],
              ),
            );
          } else if (state is PlayListError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
        
      ),
    );
  }
Widget _songs(List<SongEntity> songs) {
  return ListView.separated(
    itemCount: songs.length,
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    separatorBuilder: (context, index) => const Divider(),
    itemBuilder: (context, index) {
      final song = songs[index];
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => SongPlayerPage(songEntity: song)));
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                song.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey[300],
                  child: Icon(Icons.music_note, color: Colors.grey[700]),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(song.title, style: TextStyle(fontWeight: FontWeight.w600)),
                Text(song.artist, style: TextStyle(fontWeight: FontWeight.w400, color: Colors.grey[600])),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${(song.duration ~/ 60).toString().padLeft(2, '0')}:${(song.duration % 60).toString().padLeft(2, '0')}',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(width: 12),
          FavouriteButton(song: songs[index]),
        ],
      );
    },
  );
}


}