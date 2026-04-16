// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/requests/verify_otp.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'verifyOtp_event.dart';
import 'verifyOtp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOTPState> {
  final AuthRepository repository;

  VerifyOtpBloc(this.repository) : super(VerifyOTPInitial()) {
    on<VerifyOtpRequested>(_onVerifyOtpRequested);
  }

  Future<void> _onVerifyOtpRequested(
      VerifyOtpRequested event,
    Emitter<VerifyOTPState> emit,
  ) async {
    emit(VerifyOTPLoading());

    try {
      final request = VerifyOtp(
        (b) =>
            b
              ..email = event.email
              ..otp = event.otp
              ..type = event.type,
      );


      final response = await repository.verifyOtp(request);
      emit(VerifyOTPSuccess(response, event.email));

    } catch (e) {
      emit(VerifyOTPFailure(e.toString()));
    }
  }
}
