// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/inspectionRequest/InspectionRequestedEvent.dart';
import 'package:morningstar/bloc/inspectionRequest/InspectionRequestedState.dart';
import 'package:morningstar/bloc/logout/logout_event.dart';
import 'package:morningstar/bloc/logout/logout_state.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import '../../models/AppliedPropertyResponse.dart';
import '../../network_config/repositories/auth_repository.dart';

class InspectionRequestedBloc extends Bloc<InspectionRequestedEvent, InspectionRequestedState> {
  final MainRepository repository;

  InspectionRequestedBloc(this.repository) : super(InspectionRequestedInitial()) {
    on<InspectionRequested>(_onInspectionRequestedRequested);
  }

  Future<void> _onInspectionRequestedRequested(
      InspectionRequested event,
    Emitter<InspectionRequestedState> emit,
  ) async {
    emit(InspectionRequestedLoading());

    try {
      final request = InspectionRequested( property_id: event.property_id);

      final response = await repository.inspectionSubmitRequest(request);

      emit(InspectionRequestedSuccess(response.data));
    } catch (e) {
      emit(InspectionRequestedFailure(e.toString()));
    }
  }
}
