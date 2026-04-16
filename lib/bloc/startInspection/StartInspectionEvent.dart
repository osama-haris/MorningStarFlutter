import 'package:equatable/equatable.dart';

abstract class StartInspectionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}


class StartInspectionRequest extends StartInspectionEvent {
  final String propertyID;
  final String otp;

  StartInspectionRequest({required this.propertyID, required this.otp});

  factory StartInspectionRequest.fromJson(Map<String, dynamic> json) {
    return StartInspectionRequest(
      propertyID: json['property_id'],
      otp: json['otp'],
    );
  }
  Map<String, dynamic> toJson() {
    return {"property_id": propertyID, "otp": otp};
  }
}
