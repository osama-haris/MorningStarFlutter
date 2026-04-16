import 'package:equatable/equatable.dart';

abstract class InspectionDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class InspectionDetailEventRequested extends InspectionDetailEvent {
  final String id;

  InspectionDetailEventRequested({required this.id});
}
