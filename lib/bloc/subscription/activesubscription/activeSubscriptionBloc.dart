import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'activeSubscriptionEvent.dart';
import 'activeSubscriptionState.dart';

class activeSubscriptionBloc
    extends Bloc<activeSubscriptionEvent, activeSubscriptionState> {
  final MainRepository mainRepo;

  activeSubscriptionBloc(this.mainRepo)
    : super(activeSubscriptionStateInitial()) {
    on<getActiveSubscription>((event, emit) async {
      emit(activeSubscriptionStateLoading());
      try {
        final data =
            await mainRepo.getMySubscriptions(); // token internally use hoga
        emit(activeSubscriptionStateSuccess(data.data!));
      } catch (e) {
        emit(activeSubscriptionStateFailure(e.toString()));
      }
    });
  }
}
