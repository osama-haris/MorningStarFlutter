// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/resend_otp/resend_otp_event.dart';
import 'package:morningstar/bloc/resend_otp/resend_otp_state.dart';
import '../../models/requests/forgot_password_request.dart';
import '../../network_config/repositories/auth_repository.dart';


class ResendOtpBloc
    extends Bloc<ResendOtpEvent, ResendOtpState> {
  final AuthRepository repository;

  ResendOtpBloc(this.repository) : super(ResendOtpInitial()) {
    on<ResendOtpRequested>(_onResendOtpBlocRequested);
  }

  Future<void> _onResendOtpBlocRequested(
      ResendOtpRequested event,
      Emitter<ResendOtpState> emit,
      ) async {
    emit(ResendOtpLoading());

    try {
      final request = ForgotPasswordRequest((b) => b..email = event.email);

      final response = await repository.resendOtp(request);

      // emit(ResendOtpSuccess(response,  event.email, response.data!));
      emit(ResendOtpSuccess( response.data!));
    } catch (e) {
      emit(ResendOtpFailure(e.toString()));
    }
  }
}
