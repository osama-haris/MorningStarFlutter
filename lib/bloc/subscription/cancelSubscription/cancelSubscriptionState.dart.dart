// forgetpassword_state.dart
import 'package:equatable/equatable.dart';
import 'package:morningstar/models/CancelSubscriptionResponse.dart';


abstract class cancelSubscriptionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class cancelSubscriptionInitial extends cancelSubscriptionState {
  @override
  List<Object?> get props => [];
}

class cancelSubscriptionLoading extends cancelSubscriptionState {
  @override
  List<Object?> get props => [];
}

class cancelSubscriptionSuccess extends cancelSubscriptionState {
  CancelSubscriptionResponse data;
  cancelSubscriptionSuccess(this.data);

}

class cancelSubscriptionFailure extends cancelSubscriptionState {
  final int statusCode;
  final String error;

  cancelSubscriptionFailure(this.statusCode, this.error);

  @override
  List<Object?> get props => [statusCode, error];
}
