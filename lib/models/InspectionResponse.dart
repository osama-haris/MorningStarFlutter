import 'InspectionRequest.dart';

class InspectionResponse {
  final String message;
  final List<InspectionRequest> data;
  final int totalInspection;
  final int openInspection;
  final int closeInspection;
  final int upcomingInspection;

  final String? nextCursor;

  InspectionResponse({
    required this.message,
    required this.data,
    this.totalInspection = 0,
    this.openInspection = 0,
    this.closeInspection = 0,
    this.upcomingInspection = 0,
    this.nextCursor,
  });

  factory InspectionResponse.fromJson(Map<String, dynamic> json) {
    return InspectionResponse(
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => InspectionRequest.fromJson(e))
          .toList(),
      totalInspection: json['total_inspection'] ?? 0,
      openInspection: json['open_inpection'] ?? 0,
      closeInspection: json['close_inpection'] ?? 0,
      upcomingInspection: json['upcoming_inpection'] ?? 0,
      nextCursor: json['next_cursor'],
    );
  }
}
