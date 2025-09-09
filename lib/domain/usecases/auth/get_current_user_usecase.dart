import 'package:dartz/dartz.dart';



import 'package:my_app/data/repositoryImpl/auth/auth_repository.dart';
import 'package:my_app/service_locator.dart';
import 'package:my_app/usecase/usecase.dart'; 

class GetCurrentUserUsecase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call(params) {
    return sl.call<AuthRepository>().getUser();
  }
}
