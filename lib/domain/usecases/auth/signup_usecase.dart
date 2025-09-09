import 'package:dartz/dartz.dart';
import 'package:my_app/data/models/auth/user_model.dart';
import 'package:my_app/data/repositoryImpl/auth/auth_repository.dart';
import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart';

class SignupUsecase implements UseCase<Either, UserModel?> {
  @override
  Future<Either> call(UserModel? params) {
    return sl.call<AuthRepository>().signUp(params!);
  }
}
