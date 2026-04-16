// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/ForgetPasswordResponse.dart';

abstract class ResendOtpState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ResendOtpInitial extends ResendOtpState {}

class ResendOtpLoading extends ResendOtpState {}

class ResendOtpSuccess extends ResendOtpState {
  // final dynamic user;
  // final String email;
  ForgetPasswordResponse data;

  // ResendOtpSuccess(this.user, this.email, this.data);
  ResendOtpSuccess(this.data);
}

class ResendOtpFailure extends ResendOtpState {
  final String error;

  ResendOtpFailure(this.error);
}
