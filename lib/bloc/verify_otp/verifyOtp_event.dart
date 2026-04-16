import 'package:equatable/equatable.dart';

abstract class VerifyOtpEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class VerifyOtpRequested extends VerifyOtpEvent {
  final String email;
  final String otp;
  final String type;

  VerifyOtpRequested({
    required this.email,
    required this.otp,
    required this.type,
  });
}
