// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';

abstract class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginLoading extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginSuccess extends LoginState {
  LoginResponse data;

  LoginSuccess(this.data);
}

class LoginServerFailure extends LoginState {
  final int statusCode;
  final String error;


  LoginServerFailure(this.statusCode, this.error);

  @override
  List<Object?> get props => [statusCode, error];
}

class LoginFailure extends LoginState {
  final String error;
  final int? statusCode;

  LoginFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}

class LoginStateNetworkError extends LoginState {
  final String error;

  LoginStateNetworkError(this.error,);

  @override
  List<Object?> get props => [error];
}
