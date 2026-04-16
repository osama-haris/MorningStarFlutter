import 'package:equatable/equatable.dart';
import 'package:morningstar/models/CompletedInspectionSignatureResponse.dart';

import '../../models/CreateInspectionResponse.dart';
import '../../models/auth_response.dart';

abstract class CompleteInspectionSignatureState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CompleteInspectionSignatureInitial
    extends CompleteInspectionSignatureState {}

class CompleteInspectionSignatureLoading
    extends CompleteInspectionSignatureState {}

class CompleteInspectionSignatureSuccess
    extends CompleteInspectionSignatureState {
  final CompletedInspectionSignatureResponse
  completedInspectionSignatureResponse;

  CompleteInspectionSignatureSuccess(this.completedInspectionSignatureResponse);
}

class CompleteInspectionSignatureFailure
    extends CompleteInspectionSignatureState {
  final String error;

  CompleteInspectionSignatureFailure(this.error);
}
