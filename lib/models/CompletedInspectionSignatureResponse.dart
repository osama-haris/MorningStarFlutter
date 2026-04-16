import 'CreateInspection.dart';

class CompletedInspectionSignatureResponse {
  final String message;
  final CreateInspection? data;   // 👈 nullable

  CompletedInspectionSignatureResponse({
    required this.message,
    this.data,
  });

  factory CompletedInspectionSignatureResponse.fromJson(Map<String, dynamic> json) {
    return CompletedInspectionSignatureResponse(
      message: json['message'] ?? '',
      data: json['data'] != null
          ? CreateInspection.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'data': data?.toJson(),
    };
  }
}