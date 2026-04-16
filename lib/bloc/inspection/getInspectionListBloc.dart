import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';

import '../../utils/NetworkUtils.dart';
import 'getInspectionListEvent.dart';
import 'getInspectionListState.dart';

class getInspectionListBloc extends Bloc<getInspectionListEvent, getInspectionListState> {
  final MainRepository mainRepo;

  getInspectionListBloc(this.mainRepo) : super(getInspectionListStateInitial()) {
    on<getInspectionList>((event, emit) async {
      emit(getInspectionListStateLoading());
      try {
        final data =
            await mainRepo.getInspectionsList(); // token internally use hoga
        emit(getInspectionListStateSuccess(data.data!));
      } catch (e) {
        emit(getInspectionListStateFailure(e.toString()));
      }
    });



  }
}
