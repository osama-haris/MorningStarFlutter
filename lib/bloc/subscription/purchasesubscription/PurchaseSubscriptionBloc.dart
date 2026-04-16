// forgetpassword_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:morningstar/network_config/repositories/main_repository.dart';

import 'PurchaseSubscriptionEvent.dart';
import 'PurchaseSubscriptionState.dart';

class PurchaseSubscriptionBloc
    extends Bloc<PurchaseSubscriptionEvent, PurchaseSubscriptionState> {
  final MainRepository repository;

  PurchaseSubscriptionBloc(this.repository)
    : super(PurchaseSubscriptionInitial()) {
    on<purchaseSubscriptionRequest>(_onPurchasedSubscriptionRequested);
  }

  Future<void> _onPurchasedSubscriptionRequested(
    purchaseSubscriptionRequest event,
    Emitter<PurchaseSubscriptionState> emit,
  ) async {
    emit(PurchaseSubscriptionLoading());

    try {
      final request = purchaseSubscriptionRequest(
        packageID: event.packageID,
        payment_methodID: event.payment_methodID,
      );

      final response = await repository.buySubscription(request);

      emit(PurchaseSubscriptionSuccess(response.message));
    } catch (e) {
      emit(PurchaseSubscriptionFailure(e.toString()));
    }
  }
}
