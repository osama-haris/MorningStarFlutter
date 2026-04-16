// forgetpassword_state.dart
import 'package:equatable/equatable.dart';

abstract class LogoutState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LogoutInitial extends LogoutState {}

class LogoutLoading extends LogoutState {}

class LogoutSuccess extends LogoutState {
  final String message;

  LogoutSuccess(this.message);
}

class LogoutFailure extends LogoutState {
  final String error;

  LogoutFailure(this.error);
}
