import 'InspectionRequest.dart';

class InspectionDetailResponse {
  final String message;
  final InspectionRequest data;

  InspectionDetailResponse({
    required this.message,
    required this.data,
  });

  factory InspectionDetailResponse.fromJson(Map<String, dynamic> json) {
    return InspectionDetailResponse(
      message: json['message'] ?? '',
      data: InspectionRequest.fromJson(json['data'])
    );
  }
}
