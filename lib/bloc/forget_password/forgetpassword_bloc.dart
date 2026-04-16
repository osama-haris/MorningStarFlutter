// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/requests/forgot_password_request.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'forgetpassword_event.dart';
import 'forgetpassword_state.dart';

class ForgetPasswordBloc
    extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  final AuthRepository repository;

  ForgetPasswordBloc(this.repository) : super(ForgetPasswordInitial()) {
    on<ForgetPasswordRequested>(_onforgetPasswordRequested);
  }

  Future<void> _onforgetPasswordRequested(
    ForgetPasswordRequested event,
    Emitter<ForgetPasswordState> emit,
  ) async {
    emit(ForgetPasswordLoading());

    try {
      final request = ForgotPasswordRequest((b) => b..email = event.email);

      final response = await repository.forgotPassword(request);

      emit(ForgetPasswordSuccess(response.data!, false, event.email));
    } catch (e) {
      emit(ForgetPasswordFailure(e.toString()));
    }
  }
}
