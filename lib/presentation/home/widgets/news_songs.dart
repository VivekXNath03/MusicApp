import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/common/helpers/is_dark_mode.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';
import 'package:my_app/presentation/home/bloc/news_songs_cubit.dart';
import 'package:my_app/presentation/home/bloc/news_songs_state.dart';
import 'package:my_app/presentation/song_player/pages/song_player.dart';

class NewsSongs extends StatelessWidget {
  const NewsSongs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewsSongsCubit()..getNewsSongs(),
      child: SizedBox(
        height: 200,
        child: BlocBuilder<NewsSongsCubit, NewsSongsState>(
          builder: (context, state) {
            if (state is NewsSongsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is NewsSongsError) {
              return Center(child: Text(state.message));
            } else if (state is NewsSongsLoaded) {
              // Debug print: show all songs and their image URLs
              for (var song in state.songs) {
                print('[NewsSongs] Song: ${song.title}, Artist: ${song.artist}, ImageURL: ${song.imageUrl}');
              }
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SongPlayerPage(songEntity: state.songs[index],)));
                    },
                    child: SizedBox(
                      width: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 210,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: NetworkImage(state.songs[index].imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Align(
                               alignment: Alignment.bottomRight,
                              child: Container(
                                height: 40,
                                width: 40,
                               transform: Matrix4.translationValues(10, 10, 0),
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle ,
                                  color: context.isDarkMode ? AppColors.darkGrey : Colors.white,
                                ),
                                child: Icon(Icons.play_arrow_rounded , color: context.isDarkMode ? Colors.white : Colors.black,),
                              ), 
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            state.songs[index].title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 16 , fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 5,) ,
                          Text(
                            state.songs[index].artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12 , fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemCount: state.songs.length,
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
