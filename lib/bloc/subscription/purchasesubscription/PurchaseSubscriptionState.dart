// forgetpassword_state.dart
import 'package:equatable/equatable.dart';


abstract class PurchaseSubscriptionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PurchaseSubscriptionInitial extends PurchaseSubscriptionState {}

class PurchaseSubscriptionLoading extends PurchaseSubscriptionState {}

class PurchaseSubscriptionSuccess extends PurchaseSubscriptionState {
  final String message;

  PurchaseSubscriptionSuccess(this.message);
}

class PurchaseSubscriptionFailure extends PurchaseSubscriptionState {
  final String error;

  PurchaseSubscriptionFailure(this.error);
}
