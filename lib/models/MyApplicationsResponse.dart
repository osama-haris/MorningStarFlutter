
import 'package:morningstar/models/ApplicationResponse.dart';

class MyApplicationsResponse {
  final String message;
  final List<ApplicationResponse> data;
  final String? nextCursor;

  MyApplicationsResponse({
    required this.message,
    required this.data,
    this.nextCursor,
  });

  factory MyApplicationsResponse.fromJson(Map<String, dynamic> json) {
    return MyApplicationsResponse(
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => ApplicationResponse.fromJson(e))
          .toList(),
      nextCursor: json['next_cursor'],
    );
  }
}