import 'package:equatable/equatable.dart';

abstract class InspectionRequestedEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class InspectionRequested extends InspectionRequestedEvent {
  final int property_id;

  InspectionRequested({required this.property_id});

  Map<String, dynamic> toJson() {
    return {"property_id": property_id,};
  }
}
