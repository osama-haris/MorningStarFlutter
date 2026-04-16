// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/auth_response.dart';

import '../../models/auth_response.dart';

abstract class ProfileSetupState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProfileSetupInitial extends ProfileSetupState {}

class ProfileSetupLoading extends ProfileSetupState {


}

class ProfileSetupSuccess extends ProfileSetupState {
  final String message;

  ProfileSetupSuccess(this.message);
}

class ProfileSetupFailure extends ProfileSetupState {
  final String error;

  ProfileSetupFailure(this.error);
}
