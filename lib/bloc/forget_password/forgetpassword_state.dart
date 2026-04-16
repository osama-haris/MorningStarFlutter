// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/ForgetPasswordResponse.dart';

abstract class ForgetPasswordState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordInitial extends ForgetPasswordState {}

class ForgetPasswordLoading extends ForgetPasswordState {}

class ForgetPasswordSuccess extends ForgetPasswordState {

  ForgetPasswordResponse data;
  bool isFromSignUp = false;
  final String email;

  ForgetPasswordSuccess(this.data,this.isFromSignUp, this.email);
}

class ForgetPasswordFailure extends ForgetPasswordState {
  final String error;

  ForgetPasswordFailure(this.error);
}
