import 'package:equatable/equatable.dart';

abstract class ResetPasswordEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ResetPasswordRequested extends ResetPasswordEvent {
  final String email;
  final String newPassword;
  final String confirmPassword;

  ResetPasswordRequested({
    required this.email,
    required this.newPassword,
    required this.confirmPassword,
  });
}


