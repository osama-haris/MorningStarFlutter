// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/auth_response.dart';

import '../../models/auth_response.dart';

abstract class EditProfileState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EditProfileInitial extends EditProfileState {}

class EditProfileLoading extends EditProfileState {


}

class EditProfileSuccess extends EditProfileState {
  final String message;

  EditProfileSuccess(this.message);
}

class EditProfileFailure extends EditProfileState {
  final String error;

  EditProfileFailure(this.error);
}
