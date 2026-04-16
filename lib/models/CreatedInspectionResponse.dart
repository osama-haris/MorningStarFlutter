import 'package:morningstar/models/CreatedInspection.dart';

import 'InspectionRequest.dart';

class CreatedInspectionResponse {
  final String message;
  final CreatedInspection? data;

  CreatedInspectionResponse({required this.message, required this.data});

  factory CreatedInspectionResponse.fromJson(Map<String, dynamic> json) {
    return CreatedInspectionResponse(
      message: json['message'] ?? '',
      data:
          json['data'] != null
              ? CreatedInspection.fromJson(json['data'])
              : null,
    );
  }
}
