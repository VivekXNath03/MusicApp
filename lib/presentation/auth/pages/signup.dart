import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_app/common/helpers/is_dark_mode.dart';
import 'package:my_app/common/widgets/appbar/basic_app_bar.dart';
import 'package:my_app/common/widgets/buttons/basic_app_button.dart';
import 'package:my_app/core/configs/assets/app_vectors.dart';
import 'package:my_app/data/models/auth/user_model.dart';
import 'package:my_app/domain/usecases/auth/signup_usecase.dart';
import 'package:my_app/presentation/auth/pages/signin.dart';
import 'package:my_app/presentation/home/pages/home.dart';
import 'package:my_app/service_locator.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

  
  static final TextEditingController fullNameController = TextEditingController();
  static final TextEditingController emailController = TextEditingController();
  static final TextEditingController passwordController = TextEditingController();

  
  Widget registerText() {
    return const Text(
      'Register',
      style: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget fullNameField(BuildContext context) {
    return TextField(
      controller: fullNameController,
      decoration: InputDecoration(
        hintText: "Full Name",
        hintStyle: TextStyle(
          fontSize: 14,
          color: context.isDarkMode ? Colors.white : Colors.black,
        ),
      ).applyDefaults(Theme.of(context).inputDecorationTheme),
    );
  }

  Widget emailField(BuildContext context) {
    return TextField(
      controller: emailController,
      decoration: InputDecoration(
        hintText: "Email",
        hintStyle: TextStyle(
          fontSize: 14,
          color: context.isDarkMode ? Colors.white : Colors.black,
        ),
      ).applyDefaults(Theme.of(context).inputDecorationTheme),
    );
  }

  Widget passwordField(BuildContext context) {
    return TextField(
      controller: passwordController,
      decoration: InputDecoration(
        hintText: "Password",
        hintStyle: TextStyle(
          fontSize: 14,
          color: context.isDarkMode ? Colors.white : Colors.black,
        ),
      ).applyDefaults(Theme.of(context).inputDecorationTheme),
    );
  }

  Widget signInText(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Already have an account? ",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) =>  Signin()),
            );
          },
          child: Text(
            "Sign In",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.blue.shade700,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        title: SvgPicture.asset(
          AppVectors.logo,
          height: 40,
          width: 40,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 50,
            horizontal: 30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              registerText(),
              const SizedBox(height: 50),
              fullNameField(context),
              const SizedBox(height: 20),
              emailField(context),
              const SizedBox(height: 20),
              passwordField(context),
              const SizedBox(height: 20),
              BasicAppButton(
                onPressed: () async {
                  final result = await sl<SignupUsecase>().call(
                    UserModel(
                      fullName: fullNameController.text,
                      email: emailController.text,
                      password: passwordController.text,
                    ),
                  );
                  result.fold(
                    (failure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Signup failed: ${failure.toString()}')),
                      );
                    },
                    (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Signup successful!')),
                      );
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomePage()),
                        (route) => false,
                      );
                    },
                  );
                },
                title: "Create Account",
              ),
              const SizedBox(height: 30),
              signInText(context),
            ],
          ),
        ),
      ),
    );
  }
}