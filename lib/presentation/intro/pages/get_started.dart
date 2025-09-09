import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_app/common/widgets/buttons/basic_app_button.dart';
import 'package:my_app/core/configs/assets/app_images.dart';
import 'package:my_app/core/configs/assets/app_vectors.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';
import 'package:my_app/presentation/mode/pages/choose_mode.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override 
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 50),
            decoration: BoxDecoration( 
              image: DecorationImage(
                image: AssetImage(AppImages.getStarted),
                fit: BoxFit.cover,
              ),
            ),
             
          ) , 
          Container(
            color: Colors.black.withOpacity(0.15) ,
          ) , 
          Padding(
            padding: const EdgeInsets.all( 40),
            child: Column(
                children: [
                  Align(alignment:Alignment.topCenter ,  child: SvgPicture.asset(AppVectors.logo)) , 
                  Spacer() , 
                  Text('Enjoy Listening to Music' , style:TextStyle(color: Colors.white , fontSize: 18 , fontWeight: FontWeight.bold) ,),
                  SizedBox(height: 21,),
                  Text('Enjoy Listening to Music' , style:TextStyle(color: AppColors.grey , fontSize: 13 , fontWeight: FontWeight.w500) , textAlign: TextAlign.center,),
                  SizedBox(height: 20,) , 
                  BasicAppButton( 
                     onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => const ChooseMode() ));
                     } ,
                     title: 'Get Started' ,
                  )
                ],
              ),
          ), 
         ],
      ),
    );
  }
}