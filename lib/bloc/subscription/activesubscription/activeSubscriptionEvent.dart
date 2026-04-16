import 'package:equatable/equatable.dart';

abstract class activeSubscriptionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Event to fetch user detail using token
class getActiveSubscription extends activeSubscriptionEvent {}