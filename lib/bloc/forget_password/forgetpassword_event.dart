import 'package:equatable/equatable.dart';

abstract class ForgetPasswordEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordRequested extends ForgetPasswordEvent {
  final String email;

  ForgetPasswordRequested({
    required this.email,
  });
}


