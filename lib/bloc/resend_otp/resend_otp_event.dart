import 'package:equatable/equatable.dart';

abstract class ResendOtpEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ResendOtpRequested extends ResendOtpEvent {
  final String email;

  ResendOtpRequested({
    required this.email,
  });
}


