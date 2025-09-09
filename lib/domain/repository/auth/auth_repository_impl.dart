import 'package:dartz/dartz.dart';
import 'package:my_app/data/models/auth/signin_user_model.dart';

import 'package:my_app/data/models/auth/user_model.dart';
import 'package:my_app/data/sources/auth/auth_firebase_service.dart';
import 'package:my_app/data/repositoryImpl/auth/auth_repository.dart';
import 'package:my_app/service_locator.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either> signIn(SignInUserModel user)async{
    
    return await sl<AuthFirebaseService>().signIn(user);
  }

  @override
  Future<void> signOut() async {
    
    await sl<AuthFirebaseService>().signOut();
  }

  @override
  Future<Either<Exception, UserModel>> signUp(UserModel user) async{
    try {
      await sl<AuthFirebaseService>().signUp(user);
      return Right(user);
    } catch (e) {
      return Left(Exception('Failed to sign up'));
    }
  }
  
  @override
  Future<Either> getUser()async {
    return await sl<AuthFirebaseService>().getUser();
  }
}