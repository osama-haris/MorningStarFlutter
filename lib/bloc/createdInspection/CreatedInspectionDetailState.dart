// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/login_response.dart';

import '../../models/CreatedInspectionResponse.dart';
import '../../models/InspectionDetailResponse.dart';
import '../../models/InspectionRequest.dart';
import '../../models/InspectionResponse.dart';

abstract class CreatedInspectionDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreatedInspectionDetailInitial extends CreatedInspectionDetailState {
  @override
  List<Object?> get props => [];
}

class CreatedInspectionDetailLoading extends CreatedInspectionDetailState {
  @override
  List<Object?> get props => [];
}

class CreatedInspectionDetailSuccess extends CreatedInspectionDetailState {
  CreatedInspectionResponse data;

  CreatedInspectionDetailSuccess(this.data);
}

class CreatedInspectionDetailFailure extends CreatedInspectionDetailState {
  final int statusCode;
  final String error;

  CreatedInspectionDetailFailure(this.statusCode, this.error);

  @override
  List<Object?> get props => [statusCode, error];
}
