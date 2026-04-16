// user_detail_event.dart
import 'package:equatable/equatable.dart';

abstract class UserDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Event to fetch user detail using token
class FetchUserDetail extends UserDetailEvent {}
