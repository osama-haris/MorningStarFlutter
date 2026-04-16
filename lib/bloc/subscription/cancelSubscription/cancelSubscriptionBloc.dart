import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/subscription/cancelSubscription/cancelSubscriptionEvent.dart';
import 'package:morningstar/bloc/subscription/cancelSubscription/cancelSubscriptionState.dart.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';

class cancelSubscriptionBloc
    extends Bloc<cancelSubscriptionEvent, cancelSubscriptionState> {
  final MainRepository mainRepository;

  cancelSubscriptionBloc(this.mainRepository)
    : super(cancelSubscriptionInitial()) {
    on<cancelSubscriptionEventRequest>((event, emit) async {
      emit(cancelSubscriptionLoading());
      try {
        final data = await mainRepository.cancelSubscription(event.id);
        emit(cancelSubscriptionSuccess(data.data!));
      } catch (e) {
        emit(cancelSubscriptionFailure(-1, e.toString()));
      }
    });
  }
}
