import 'package:flutter_bloc/flutter_bloc.dart';

import '../../network_config/repositories/auth_repository.dart';
import 'get_userDetailEvent.dart';
import 'get_userDetailState.dart';

class UserDetailBloc extends Bloc<UserDetailEvent, UserDetailState> {
  final AuthRepository authRepo;

  UserDetailBloc(this.authRepo) : super(UserDetailStateInitial()) {
    on<FetchUserDetail>((event, emit) async {
      emit(UserDetailStateLoading());
      try {
        final data =
            await authRepo.getUserDetails(); // token internally use hoga
        emit(UserDetailStateSuccess(data.data!));
      } catch (e) {
        emit(UserDetailStateFailure(e.toString()));
      }
    });
  }
}
