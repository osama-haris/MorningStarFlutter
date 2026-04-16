import 'package:equatable/equatable.dart';

import '../../models/InspectionResponse.dart';
import '../../models/MyApplicationsResponse.dart';


abstract class getApplicationsListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class getApplicationsListInitial extends getApplicationsListState {
  @override
  List<Object?> get props => [];
}

class getApplicationsListLoading extends getApplicationsListState {
  @override
  List<Object?> get props => [];
}

class getApplicationsListSuccess extends getApplicationsListState {
  // InspectionResponse data;
  MyApplicationsResponse data;

  getApplicationsListSuccess(this.data);
}


class getApplicationsListFailure extends getApplicationsListState {
  final String error;
  final int? statusCode;

  getApplicationsListFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}

class getApplicationsListNetworkError extends getApplicationsListState {
  final String error;

  getApplicationsListNetworkError(this.error,);

  @override
  List<Object?> get props => [error];
}

