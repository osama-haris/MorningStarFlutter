// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';

import '../../models/InspectionDetailResponse.dart';
import '../../models/InspectionRequest.dart';
import '../../models/InspectionResponse.dart';

abstract class InspectionDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class InspectionDetailInitial extends InspectionDetailState {
  @override
  List<Object?> get props => [];
}

class InspectionDetailLoading extends InspectionDetailState {
  @override
  List<Object?> get props => [];
}

class InspectionDetailSuccess extends InspectionDetailState {
  InspectionDetailResponse data;

  InspectionDetailSuccess(this.data);
}

class InspectionDetailFailure extends InspectionDetailState {
  final int statusCode;
  final String error;

  InspectionDetailFailure(this.statusCode, this.error);

  @override
  List<Object?> get props => [statusCode, error];
}
