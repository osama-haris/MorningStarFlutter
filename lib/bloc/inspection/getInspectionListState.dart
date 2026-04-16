import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';
import 'package:morningstar/models/user_detailResponse.dart';

import '../../models/InspectionResponse.dart';

abstract class getInspectionListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class getInspectionListStateInitial extends getInspectionListState {
  @override
  List<Object?> get props => [];
}

class getInspectionListStateLoading extends getInspectionListState {
  @override
  List<Object?> get props => [];
}

class getInspectionListStateSuccess extends getInspectionListState {
  InspectionResponse data;

  getInspectionListStateSuccess(this.data);
}

class getInspectionInterNetConnectivityFailure extends getInspectionListState {
  final String error;

  getInspectionInterNetConnectivityFailure(this.error);
}

class getInspectionListStateFailure extends getInspectionListState {
  final String error;
  final int? statusCode;

  getInspectionListStateFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}
class getApplicationsListNetworkError extends getInspectionListState {
  final String error;

  getApplicationsListNetworkError(this.error,);

  @override
  List<Object?> get props => [error];
}
