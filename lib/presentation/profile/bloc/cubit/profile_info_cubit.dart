import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/domain/usecases/auth/get_current_user_usecase.dart';
import 'package:my_app/presentation/profile/bloc/cubit/profile_info_state.dart';
import 'package:my_app/service_locator.dart';

class ProfileInfoCubit extends Cubit<ProfileInfoState> {

    ProfileInfoCubit():super(ProfileInfoLoading());

   Future<void> loadProfileInfo() async {
      emit(ProfileInfoLoading());
      var result = await sl<GetCurrentUserUsecase>().call(null);
      result.fold(
        (error) => emit(ProfileInfoFailure(message: error.toString())),
        (userEntity) => emit(ProfileInfoLoaded(userEntity: userEntity))
      );
      

    

    }



}