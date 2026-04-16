// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/requests/login_request.dart';
import '../../models/requests/reset_password_request.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'reset_password_event.dart';
import 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final AuthRepository repository;

  ResetPasswordBloc(this.repository) : super(ResetPasswordInitial()) {
    on<ResetPasswordRequested>(_onResetPasswordRequested);
  }

  Future<void> _onResetPasswordRequested(
    ResetPasswordRequested event,
    Emitter<ResetPasswordState> emit,
  ) async {
    emit(ResetPasswordLoading());

    try {
      final request = ResetPasswordRequest(
        (b) =>
            b
              ..email = event.email
              ..newPassword = event.newPassword
              ..confirmPassword = event.confirmPassword,
      );

      final response = await repository.resetPassword(request);
      emit(ResetPasswordSuccess(response, event.email));
    } catch (e) {
      emit(ResetPasswordFailure(e.toString()));
    }
  }
}
