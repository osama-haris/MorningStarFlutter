import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/completeInspectionsSignature/CompleteInspectionSignatureEvent.dart';
import 'package:morningstar/bloc/completeInspectionsSignature/CompleteInspectionSignatureState.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';

class CompleteInspectionSignatureBloc extends Bloc<CompleteInspectionSignatureEvent, CompleteInspectionSignatureState> {
  final MainRepository repository;

  CompleteInspectionSignatureBloc(this.repository)
    : super(CompleteInspectionSignatureInitial()) {
    on<CompleteInspectionSignRequest>(_onCompletedInspectionSignatureRequested);
  }

  Future<void> _onCompletedInspectionSignatureRequested(
    CompleteInspectionSignRequest event,
    Emitter<CompleteInspectionSignatureState> emit,
  ) async {
    emit(CompleteInspectionSignatureLoading());

    try {
      final request = CompleteInspectionSignRequest(
        propertyId: event.propertyId,
        adminSignaturePath: event.adminSignaturePath,
        ownserSignaturePath: event.ownserSignaturePath,
      );

      final response = await repository.completedInspectionSignature(request);

      final inspectionsResponse = response.data;
      if (inspectionsResponse != null) {
        emit(CompleteInspectionSignatureSuccess(inspectionsResponse));
      } else {
        emit(CompleteInspectionSignatureFailure(e.toString()));
      }
    } catch (e) {
      emit(CompleteInspectionSignatureFailure(e.toString()));
    }
  }
}
