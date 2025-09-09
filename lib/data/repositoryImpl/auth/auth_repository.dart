

import 'package:dartz/dartz.dart';
import 'package:my_app/data/models/auth/signin_user_model.dart';

import 'package:my_app/data/models/auth/user_model.dart';

abstract class AuthRepository {
  
  Future<Either> signIn(SignInUserModel user);
  Future<Either> signUp(UserModel user);
  Future<Either> getUser();

  Future<void> signOut();
}
