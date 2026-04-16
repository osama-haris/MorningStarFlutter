// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/change_password/change_password_event.dart';
import 'package:morningstar/bloc/change_password/change_password_state.dart';
import '../../network_config/repositories/auth_repository.dart';


class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  final AuthRepository repository;

  ChangePasswordBloc(this.repository) : super(ChangePasswordInitial()) {
    on<ChangePasswordEventRequested>(_onchangePasswordRequested);
  }

  Future<void> _onchangePasswordRequested(
    ChangePasswordEventRequested event,
    Emitter<ChangePasswordState> emit,
  ) async {
    emit(ChangePasswordLoading());

    try {
      final request = ChangePasswordEventRequested(
        old_password: event.old_password,
        new_password: event.new_password,
      );

      final response = await repository.changePassword(request);

      emit(ChangePasswordSuccess(response.message));
    } catch (e) {
      emit(ChangePasswordFailure(e.toString()));
    }
  }
}
