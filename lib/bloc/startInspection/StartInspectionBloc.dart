import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:morningstar/network_config/repositories/main_repository.dart';

import 'StartInspectionEvent.dart';
import 'StartInspectionState.dart';

class StartInspectionBloc
    extends Bloc<StartInspectionEvent, StartInspectionState> {
  final MainRepository repository;

  StartInspectionBloc(this.repository) : super(StartInspectionInitial()) {
    on<StartInspectionRequest>(_onPurchasedSubscriptionRequested);
  }

  Future<void> _onPurchasedSubscriptionRequested(
    StartInspectionRequest event,
    Emitter<StartInspectionState> emit,
  ) async {
    emit(StartInspectionLoading());

    try {
      final request = StartInspectionRequest(
        propertyID: event.propertyID,
        otp: event.otp,
      );

      final response = await repository.startInspection(request);
      emit(StartInspectionSuccess(response.message));
    } catch (e) {
      emit(StartInspectionFailure(e.toString(), e is Exception ? "Exception" : "Unknown Error"));
    }
  }
}
