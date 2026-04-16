import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';
import 'package:morningstar/models/user_detailResponse.dart';

import '../../models/SocailUserResponse.dart';


abstract class UserDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserDetailStateInitial extends UserDetailState {
  @override
  List<Object?> get props => [];
}

class UserDetailStateLoading extends UserDetailState {
  @override
  List<Object?> get props => [];
}

class UserDetailStateSuccess extends UserDetailState {
  // UserDetailResponse data;
  SocailUserResponse data;

  UserDetailStateSuccess(this.data);
}


class UserDetailStateFailure extends UserDetailState {
  final String error;
  final int? statusCode;

  UserDetailStateFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}

