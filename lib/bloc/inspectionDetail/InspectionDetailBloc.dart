import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/inspectionDetail/InspectionDetailState.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';

import 'InspectionDetailEvent.dart';

class InspectionDetailBloc  extends Bloc<InspectionDetailEvent,InspectionDetailState>{
  final MainRepository mainRepository;


  InspectionDetailBloc(this.mainRepository) : super(InspectionDetailInitial()) {
    on<InspectionDetailEventRequested>((event, emit) async {
      emit(InspectionDetailLoading());
      try {
        final data = await mainRepository.getInspectionDetail(event.id);
        emit(InspectionDetailSuccess(data.data!));
      } catch (e) {
        emit(InspectionDetailFailure(-1, e.toString()));
      }
    });
  }
}