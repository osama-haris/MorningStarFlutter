// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/auth_response.dart';

import '../../models/auth_response.dart';

abstract class SignupState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignUpInitial extends SignupState {}

class SignUpLoading extends SignupState {}

class SignUpSuccess extends SignupState {
  final AuthResponse authResponse;
  bool isFromSignUp = true;


  SignUpSuccess(this.authResponse);
}

class SignUpFailure extends SignupState {
  final String error;

  SignUpFailure(this.error);
}
