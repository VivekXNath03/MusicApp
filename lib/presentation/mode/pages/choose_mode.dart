import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_app/common/widgets/buttons/basic_app_button.dart';
import 'package:my_app/core/configs/assets/app_images.dart';
import 'package:my_app/core/configs/assets/app_vectors.dart';
import 'package:my_app/presentation/auth/pages/signup_or_signin.dart';
import 'package:my_app/presentation/mode/bloc/theme_cubit.dart';


class ChooseMode extends StatelessWidget {
  const ChooseMode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 50),
            decoration: BoxDecoration( 
              image: DecorationImage(
                image: AssetImage(AppImages.chooseMode),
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
                  Text('Choose Mode' , style:TextStyle(color: Colors.white , fontSize: 18 , fontWeight: FontWeight.bold) ,),
                  SizedBox(height: 40,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          GestureDetector(
                            onTap :(){
                             context.read<ThemeCubit>().updateTheme(ThemeMode.light);
                            } , 
                            child: ClipOval(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: Color(0xff30393C).withOpacity(0.5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(AppVectors.sun, fit: BoxFit.none,),
                                  ),
                                   
                                   
                                   
                                ),
                                
                              ),
                            ),
                          ),
                          SizedBox(height: 10,) , 
                          Text('Light' , style: TextStyle(color: Colors.white),)
                        ],
                      ) , 
                      SizedBox(width: 50,) , 
                      Column(
                        children: [
                          GestureDetector(
                            
                             onTap :(){
                             context.read<ThemeCubit>().updateTheme(ThemeMode.dark);
                            } ,

                            child: ClipOval(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: Color(0xff30393C).withOpacity(0.5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(AppVectors.moon, fit: BoxFit.none,),
                                  ),
                                ),
                               ),
                            ),
                          ),
                          Text('Dark' , style: TextStyle(color: Colors.white),)
                        ],
                      ),

                    ],
                  ) , 
                  SizedBox(height: 50,) , 
                  BasicAppButton( 
                     onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => const SignupOrSignin() ));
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