// forgetpassword_state.dart
import 'package:equatable/equatable.dart';

import '../../models/AppliedPropertyResponse.dart';

abstract class InspectionRequestedState extends Equatable {
  @override
  List<Object?> get props => [];
}

class InspectionRequestedInitial extends InspectionRequestedState {}

class InspectionRequestedLoading extends InspectionRequestedState {}

class InspectionRequestedSuccess extends InspectionRequestedState {

   // final String message;
  final  AppliedPropertyResponse? data;

  InspectionRequestedSuccess(this.data);
}

class InspectionRequestedFailure extends InspectionRequestedState {
  final String error;

  InspectionRequestedFailure(this.error);
}
