import 'package:equatable/equatable.dart';

abstract class SignupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignUpRequested extends SignupEvent {
  final String full_name;
  final String email;
  final String password;
  final String phone;
  final String? fcm_token;

  SignUpRequested({
    required this.full_name,
    required this.email,
    required this.password,
    required this.phone,
    required this.fcm_token,
  });
}
