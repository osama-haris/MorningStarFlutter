import 'package:equatable/equatable.dart';
import '../../../models/ActiveSubscription.dart';
import '../../../models/ActiveSubscriptionResponse.dart';




abstract class activeSubscriptionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class activeSubscriptionStateInitial extends activeSubscriptionState {
  @override
  List<Object?> get props => [];
}

class activeSubscriptionStateLoading extends activeSubscriptionState {
  @override
  List<Object?> get props => [];
}

class activeSubscriptionStateSuccess extends activeSubscriptionState {
  ActiveSubscriptionResponse data;

  activeSubscriptionStateSuccess(this.data);
}


class activeSubscriptionStateFailure extends activeSubscriptionState {
  final String error;
  final int? statusCode;

  activeSubscriptionStateFailure(this.error, [this.statusCode]);

  @override
  List<Object?> get props => [error, statusCode];
}

