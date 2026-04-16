// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/models/login_response.dart';
import '../../models/requests/login_request.dart';
import '../../network_config/dio/api_exception.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository repository;

  LoginBloc(this.repository) : super(LoginInitial()) {
    on<LoginRequested>(_onLoginRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    try {
      final request = LoginRequest(
        (b) =>
            b
              ..email = event.email
              ..password = event.password
              ..account_type = "Email",
      );

      final response = await repository.login(request);
      // Handle this situation:
      final loginResponse = response.data;

      if (loginResponse != null) {
        emit(LoginSuccess(loginResponse));
      } else {
        emit(LoginFailure("Invalid response"));
      }
    } catch (e) {
      emit(LoginServerFailure(
          e is ApiException ? e.statusCode ?? -1 : -1,
          e.toString(),
        ));
    //  emit(LoginFailure(e.toString(), e is ApiException ? null : -1));
      print('error Message kai ha bhai: $e ');
    }
  }
}
