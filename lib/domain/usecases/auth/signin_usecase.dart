import 'package:dartz/dartz.dart';
import 'package:my_app/data/models/auth/signin_user_model.dart';


import 'package:my_app/data/repositoryImpl/auth/auth_repository.dart';
import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart';

class SigninUsecase implements UseCase<Either, SignInUserModel?> {
  @override
  Future<Either> call(SignInUserModel? params) {
    return sl.call<AuthRepository>().signIn(params!);
  }
}
