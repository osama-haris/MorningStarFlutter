import 'package:equatable/equatable.dart';

abstract class CreatedInspectionDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreatedInspectionDetailEventRequested extends CreatedInspectionDetailEvent {
  final int id;

  CreatedInspectionDetailEventRequested({required this.id});
}
