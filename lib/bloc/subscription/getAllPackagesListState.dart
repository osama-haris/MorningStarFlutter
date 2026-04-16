import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';
import 'package:morningstar/models/user_detailResponse.dart';

import '../../models/InspectionResponse.dart';
import '../../models/PackageListResponse.dart';


abstract class getAllPackagesListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class getAllPackagesListStateInitial extends getAllPackagesListState {
  @override
  List<Object?> get props => [];
}

class getAllPackagesListStateLoading extends getAllPackagesListState {
  @override
  List<Object?> get props => [];
}

class getAllPackagesListStateSuccess extends getAllPackagesListState {
  PackageListResponse data;

  getAllPackagesListStateSuccess(this.data);
}


class getAllPackagesListStateFailure extends getAllPackagesListState {
  final String error;
  final int? statusCode;

  getAllPackagesListStateFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}

