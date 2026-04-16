import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginRequested extends LoginEvent {
  final String email;
  final String password;
  final String accountType;

  LoginRequested({
    required this.email,
    required this.password,
    required this.accountType,
  });
}


