// user_detail_event.dart
import 'package:equatable/equatable.dart';

abstract class getApplicationsListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Event to fetch user detail using token
class getApplicationsList extends getApplicationsListEvent {
  final bool assigned;

  getApplicationsList({required this.assigned});
}
