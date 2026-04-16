import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';

import 'getAllPackagesListEvent.dart';
import 'getAllPackagesListState.dart';

class getAllPackagesBloc
    extends Bloc<getAllPackagesListEvent, getAllPackagesListState> {
  final MainRepository mainRepo;

  getAllPackagesBloc(this.mainRepo) : super(getAllPackagesListStateInitial()) {
    on<getPackagesList>((event, emit) async {
      emit(getAllPackagesListStateLoading());
      try {
        final data =
            await mainRepo.getAllPackages(); // token internally use hoga
        emit(getAllPackagesListStateSuccess(data.data!));
      } catch (e) {
        emit(getAllPackagesListStateFailure(e.toString()));
      }
    });
  }
}
