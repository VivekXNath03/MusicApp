import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/common/bloc/favourite_button/cubit/favourite_button_cubit.dart';
import 'package:my_app/common/bloc/favourite_button/cubit/favourite_button_state.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';
import 'package:my_app/domain/entities/song/song_entity.dart';

class FavouriteButton extends StatelessWidget {
  final SongEntity song;
  const FavouriteButton({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    print('[FavouriteButton] songId: "${song.songId}" for song: ${song.title}');
    return BlocProvider(create: (context)=>FavouriteButtonCubit(), 
    child: BlocBuilder<FavouriteButtonCubit, FavouriteButtonState>(
      builder: (context , state){
        if(state is FavouriteButtonInitial){
          return IconButton(onPressed: (){
            context.read<FavouriteButtonCubit>().updateFavouriteState(song.songId);
          }, icon: Icon(song.isFavourite ? Icons.favorite : Icons.favorite_border, color: AppColors.darkGrey,));
        }

        if(state is  FavouriteButtonUpdated){
          return IconButton(onPressed: (){
             context.read<FavouriteButtonCubit>().updateFavouriteState(song.songId);
          }, icon: Icon(state.isFavourite ? Icons.favorite : Icons.favorite_border, color: AppColors.darkGrey,));
        }
        return Icon(Icons.favorite_border, color: AppColors.darkGrey,);
      },
    
    ),

    );
  }
}