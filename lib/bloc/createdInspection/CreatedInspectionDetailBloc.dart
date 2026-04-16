import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/createdInspection/CreatedInspectionDetailEvent.dart';
import 'package:morningstar/bloc/createdInspection/CreatedInspectionDetailState.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';


class CreatedInspectionDetailBloc
    extends Bloc<CreatedInspectionDetailEvent, CreatedInspectionDetailState> {
  final MainRepository mainRepository;

  CreatedInspectionDetailBloc(this.mainRepository)
    : super(CreatedInspectionDetailInitial()) {
    on<CreatedInspectionDetailEventRequested>((event, emit) async {
      emit(CreatedInspectionDetailLoading());
      try {
        final data = await mainRepository.getCreatedInspectionDetail(event.id);
        emit(CreatedInspectionDetailSuccess(data.data!));
      } catch (e) {
        emit(CreatedInspectionDetailFailure(-1, e.toString()));
      }
    });
  }
}
