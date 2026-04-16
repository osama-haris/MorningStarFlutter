import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/models/login_response.dart';
import '../../models/requests/login_request.dart';
import '../../network_config/dio/api_exception.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'SocialLoginEvent.dart';
import 'SocialLoginState.dart';

class SocialLoginBloc extends Bloc<SocialLoginEvent, SocialLoginState> {
  final AuthRepository repository;

  SocialLoginBloc(this.repository) : super(SocialLoginInitial()) {
    on<SocialLoginRequested>(_onSocialLoginRequested);
  }

  Future<void> _onSocialLoginRequested(
    SocialLoginRequested event,
    Emitter<SocialLoginState> emit,
  ) async {
    emit(SocialLoginLoading());

    try {
      final request = SocialLoginRequested(
        access_key: event.access_key,
        deviceToken: event.deviceToken,
        accountType: event.accountType,
      );

      final response = await repository.socialLogin(request);
      // Handle this situation:
      final loginResponse = response.data;

      if (loginResponse != null) {
        emit(SocialLoginSuccess(loginResponse));
      } else {
        emit(SocialLoginFailure("Invalid response"));
      }
    } catch (e) {
      emit(
        SocialLoginServerFailure(
          e is ApiException ? e.statusCode ?? -1 : -1,
          e.toString(),
        ),
      );
      //  emit(LoginFailure(e.toString(), e is ApiException ? null : -1));
      print('error Message kai ha bhai: $e ');
    }
  }
}
