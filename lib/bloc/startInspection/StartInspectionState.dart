// forgetpassword_state.dart
import 'package:equatable/equatable.dart';


abstract class StartInspectionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartInspectionInitial extends StartInspectionState {}

class StartInspectionLoading extends StartInspectionState {}

class StartInspectionSuccess extends StartInspectionState {
  final String message;

  StartInspectionSuccess(this.message);
}

class StartInspectionFailure extends StartInspectionState {
  final String error;
  final String statusCode;

  StartInspectionFailure(this.error, this.statusCode);
}
