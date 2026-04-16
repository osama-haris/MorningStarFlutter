// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/logout/logout_event.dart';
import 'package:morningstar/bloc/logout/logout_state.dart';
import '../../network_config/repositories/auth_repository.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  final AuthRepository repository;

  LogoutBloc(this.repository) : super(LogoutInitial()) {
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<LogoutState> emit,
  ) async {
    emit(LogoutLoading());

    try {
      final request = LogoutRequested(fcm_token: event.fcm_token);

      final response = await repository.logout(request);

      emit(LogoutSuccess(response.message));
    } catch (e) {
      emit(LogoutFailure(e.toString()));
    }
  }
}
