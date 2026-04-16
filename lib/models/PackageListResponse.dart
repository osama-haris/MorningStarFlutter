import 'Package.dart';

class PackageListResponse {
  final String message;
  final List<Package> data;
  final String? nextCursor;

  PackageListResponse({
    required this.message,
    required this.data,
    this.nextCursor,
  });

  factory PackageListResponse.fromJson(Map<String, dynamic> json) {
    return PackageListResponse(
      message: json['message'] ?? '',
      data: (json['data'] as List? ?? [])
          .map((e) => Package.fromJson(e))
          .toList(),
      nextCursor: json['next_cursor'],
    );
  }
}