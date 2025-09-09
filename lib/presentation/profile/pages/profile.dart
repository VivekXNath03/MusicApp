import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/common/helpers/is_dark_mode.dart';
import 'package:my_app/common/widgets/appbar/basic_app_bar.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';

import 'package:my_app/presentation/profile/bloc/cubit/cubit/get_favorite_song_cubit.dart';
import 'package:my_app/presentation/profile/bloc/cubit/cubit/get_favorite_song_state.dart';
import 'package:my_app/presentation/profile/bloc/cubit/profile_info_cubit.dart';
import 'package:my_app/presentation/profile/bloc/cubit/profile_info_state.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(title: Text('Profile')),
      body: Column(children: [_profileInfo(context)]),
    );
  }

  Widget _profileInfo(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileInfoCubit()..loadProfileInfo(),
      child: BlocBuilder<ProfileInfoCubit , ProfileInfoState>(builder: (context, state) {
        if (state is ProfileInfoLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is ProfileInfoLoaded) {
          
          return Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.3,
                width: double.infinity,
                
                decoration: BoxDecoration(
                  color: context.isDarkMode ? AppColors.darkGrey : Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: null,
                    child: Icon(Icons.person, size: 50),
                  ),
                  SizedBox(height: 10), 
                  Text(
                    state.userEntity.email ?? 'No Email',
                    style: TextStyle(fontSize: 16, color: AppColors.grey),
                  ),
                  SizedBox(height: 5),
                  Text(
                    state.userEntity.fullName ?? 'No Name',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  
                  ],
                ),
                ),
                SizedBox(height: 20),
              BlocProvider(
                create: (context) => GetFavoriteSongCubit()..fetchFavoriteSongs(),
                child: BlocBuilder<GetFavoriteSongCubit, GetFavoriteSongState>(
                builder: (context, favState) {
                  if (favState is GetFavoriteSongLoading) {
                  return Center(child: CircularProgressIndicator());
                  } else if (favState is GetFavoriteSongLoaded) {
                  return _getFavoriteSongs(favState.favoriteSongs);
                  } else if (favState is GetFavoriteSongError) {
                  return Text('Failed to load favorite songs');
                  } else {
                  return SizedBox();
                  }
                },
                ),
              ),
            ],
          );
            
            
          

        
          

        } else if (state is ProfileInfoFailure) {
          return Center(child: Text(state.message));
        } else {
          return SizedBox();
          
        }
      }),
    );
  }

  Widget _getFavoriteSongs(List favoriteSongs) {
    return Column(
      children: [
        Text('Favorite Songs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        ...favoriteSongs.map((song) => ListTile(
              leading: Icon(Icons.music_note),
              title: Text(song.title ?? 'No Title'),
              subtitle: Text(song.artist ?? 'No Artist'),
            )),
      ],
    );

  }


}
