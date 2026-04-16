import 'package:equatable/equatable.dart';

abstract class cancelSubscriptionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class cancelSubscriptionEventRequest extends cancelSubscriptionEvent {
  final String id;

  cancelSubscriptionEventRequest({required this.id});
}
