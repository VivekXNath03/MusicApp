import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_app/common/helpers/is_dark_mode.dart';
import 'package:my_app/common/widgets/appbar/basic_app_bar.dart';
import 'package:my_app/common/widgets/buttons/basic_app_button.dart';
import 'package:my_app/core/configs/assets/app_images.dart';
import 'package:my_app/core/configs/assets/app_vectors.dart';
import 'package:my_app/core/configs/theme/app_colors.dart';
import 'package:my_app/presentation/auth/pages/signin.dart';
import 'package:my_app/presentation/auth/pages/signup.dart';

class SignupOrSignin extends StatelessWidget {
  const SignupOrSignin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack( 
        
        children: [
           const BasicAppBar() ,
            Align( 
              alignment: Alignment.topRight,
              child: SvgPicture.asset(AppVectors.topPattern),
           ) , 
           
            Align( 
              alignment: Alignment.bottomRight,
              child: SvgPicture.asset(AppVectors.bottomPattern),
           ) , 
           Align(
            alignment: Alignment.bottomLeft , 
            child: Image.asset(AppImages.authBg),
           ) , 
            
            Align( 
              alignment: Alignment.center, 
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppVectors.logo),
                    SizedBox(height: 20), 
                    Text("Enjoy Listening To Music" , 
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: context.isDarkMode ? Colors.white : Colors.black
                    ),
                    ), 
                    SizedBox(height: 21),  
                    Text("Create an account to continue" , 
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey ,
                    ),
                    ) ,
                    
                    SizedBox(height: 21),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        BasicAppButton(onPressed: (){ 
                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => const Signup() ));
                        }, title: "Register"),
                        SizedBox(height: 20),
                        GestureDetector(
                           child: Text(
                            "Sign In",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color:context.isDarkMode ? Colors.white : Colors.black,
                            ),
                          ),
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) =>  Signin() ));
                          },
                         
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}