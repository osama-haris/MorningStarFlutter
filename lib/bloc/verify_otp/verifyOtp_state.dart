// forgetpassword_state.dart
import 'package:equatable/equatable.dart';

abstract class VerifyOTPState extends Equatable {
  @override
  List<Object?> get props => [];
}

class VerifyOTPInitial extends VerifyOTPState {}

class VerifyOTPLoading extends VerifyOTPState {}

class VerifyOTPSuccess extends VerifyOTPState {
  final dynamic user;
  final dynamic otp;

  VerifyOTPSuccess(this.user, this.otp);
}

class VerifyOTPFailure extends VerifyOTPState {
  final String error;

  VerifyOTPFailure(this.error);
}
