// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';

abstract class SocialLoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SocialLoginInitial extends SocialLoginState {
  @override
  List<Object?> get props => [];
}

class SocialLoginLoading extends SocialLoginState {
  @override
  List<Object?> get props => [];
}

class SocialLoginSuccess extends SocialLoginState {
  LoginResponse data;

  SocialLoginSuccess(this.data);
}

class SocialLoginServerFailure extends SocialLoginState {
  final int statusCode;
  final String error;

  SocialLoginServerFailure(this.statusCode, this.error);

  @override
  List<Object?> get props => [statusCode, error];
}

class SocialLoginFailure extends SocialLoginState {
  final String error;
  final int? statusCode;

  SocialLoginFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}
