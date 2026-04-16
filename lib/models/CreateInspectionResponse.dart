import 'CreateInspection.dart';

class CreateInspectionResponse {
  final String message;
  final CreateInspection? data;   // 👈 nullable

  CreateInspectionResponse({
    required this.message,
    this.data,
  });

  factory CreateInspectionResponse.fromJson(Map<String, dynamic> json) {
    return CreateInspectionResponse(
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