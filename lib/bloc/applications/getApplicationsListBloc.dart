import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';

import '../../utils/NetworkUtils.dart';
import 'getApplicationsListEvent.dart';
import 'getApplicationsListState.dart';

class getApplicationsListBloc extends Bloc<getApplicationsListEvent, getApplicationsListState> {
  final MainRepository mainRepo;

  getApplicationsListBloc(this.mainRepo) : super(getApplicationsListInitial()) {
    on<getApplicationsList>((event, emit) async {

      if (!await NetworkUtils.hasInternet()) {
        emit(getApplicationsListNetworkError("No Internet Connection"));
        return;
      }

      emit(getApplicationsListLoading());
      try {
        final data =
            await mainRepo.getApplicationsList(event.assigned);
        emit(getApplicationsListSuccess(data.data!));
      } catch (e) {
        emit(getApplicationsListFailure(e.toString()));
      }
    });
  }
}
