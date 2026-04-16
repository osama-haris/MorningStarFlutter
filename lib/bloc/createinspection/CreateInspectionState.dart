import 'package:equatable/equatable.dart';

import '../../models/CreateInspectionResponse.dart';
import '../../models/auth_response.dart';

abstract class CreateInspectionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateInspectionInitial extends CreateInspectionState {}

class CreateInspectionLoading extends CreateInspectionState {}

class CreateInspectionSuccess extends CreateInspectionState {
  final CreateInspectionResponse createInspection;

  CreateInspectionSuccess(this.createInspection);
}

class CreateInspectionFailure extends CreateInspectionState {
  final String error;

  CreateInspectionFailure(this.error);
}
