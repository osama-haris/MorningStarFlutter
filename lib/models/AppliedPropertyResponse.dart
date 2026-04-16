import 'AppliedPropertyData.dart';

class AppliedPropertyResponse {
  final String message;
  final AppliedPropertyData data;

  AppliedPropertyResponse({
    required this.message,
    required this.data,
  });

  factory AppliedPropertyResponse.fromJson(Map<String, dynamic> json) {
    return AppliedPropertyResponse(
      message: json['message'] ?? '',
      data: AppliedPropertyData.fromJson(json['data'] ?? {}),
    );
  }
}