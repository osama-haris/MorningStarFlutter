// user_detail_event.dart
import 'package:equatable/equatable.dart';

abstract class getAllPackagesListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Event to fetch user detail using token
class getPackagesList extends getAllPackagesListEvent {}
