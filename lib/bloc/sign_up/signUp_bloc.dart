// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/sign_up/signUp_event.dart';
import 'package:morningstar/bloc/sign_up/signUp_state.dart';
import '../../models/requests/register_request.dart';
import '../../network_config/repositories/auth_repository.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthRepository repository;

  SignupBloc(this.repository) : super(SignUpInitial()) {
    on<SignUpRequested>(_onSignUpRequested);
  }

  Future<void> _onSignUpRequested(
    SignUpRequested event,
    Emitter<SignupState> emit,
  ) async {
    emit(SignUpLoading());

    try {
      final request = RegisterRequest(
        (b) =>
            b
              ..full_name = event.full_name
              ..email = event.email
              ..password = event.password
              ..phone = event.phone
              ..fcm_token = event.fcm_token,
      );

      final response = await repository.register(request);

      emit(SignUpSuccess(response.data!));
    } catch (e) {
      emit(SignUpFailure(e.toString()));
    }
  }
}
