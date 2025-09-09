import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_app/common/helpers/is_dark_mode.dart';
import 'package:my_app/common/widgets/appbar/basic_app_bar.dart';
import 'package:my_app/core/configs/assets/app_images.dart';
import 'package:my_app/core/configs/assets/app_vectors.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';
import 'package:my_app/presentation/home/widgets/news_songs.dart';
import 'package:my_app/presentation/home/widgets/play_list.dart';
import 'package:my_app/presentation/profile/pages/profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key}); 

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController ;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
        appBar: BasicAppBar( 
          hideBack: true,
           title: SvgPicture.asset(AppVectors.logo , width: 40,  height: 40,), 
           action: IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const ProfilePage()));
           }, icon: Icon(Icons.person)),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _homeArtistCard(),
              _tabs(),
              SizedBox(
                height: 290,
                child: TabBarView( controller: _tabController,children:[
                  const NewsSongs() , 
                  const SizedBox(),
                  const SizedBox(),
                  const SizedBox(),
                
                ] , ),
              ),
              const PlayList(),
              
            ],
          ),
        ),
    );
  }

  Widget _homeArtistCard(){
    return Center(
      child: SizedBox(
        height: 140,
        child: Stack(
          
          
          children: [
            Align(alignment: Alignment.bottomCenter , child: SvgPicture.asset(AppVectors.homeTopCard)),
            Align(alignment: Alignment.bottomRight ,child: Padding(
              padding: const EdgeInsets.only(right: 60),
              child: Image.asset(AppImages.homeArtist),
            ))
          ],
        ),
      ),
    );
  } 

  Widget _tabs(){
    return TabBar( controller: _tabController,
    indicatorColor: AppColors.primary,
    labelColor: context.isDarkMode ? Colors.white : Colors.black,
    padding: EdgeInsets.symmetric( 
       vertical: 40,
       horizontal: 16,
    ),
     tabs: [
      Text('News' , style: TextStyle(fontWeight: FontWeight.w500 , fontSize: 16),),
      Text('Videos' , style: TextStyle(fontWeight: FontWeight.w500 , fontSize: 16),),
      Text('Artists' , style: TextStyle(fontWeight: FontWeight.w500 , fontSize: 16),),
      Text('Podcast' , style: TextStyle(fontWeight: FontWeight.w500 , fontSize: 16),),

    ]);
  }
}