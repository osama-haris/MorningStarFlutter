class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final int? statusCode;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.statusCode,
  });

  factory ApiResponse.fromJson(
      Map<String, dynamic> json, {
        required T Function(Map<String, dynamic>) parser,
        int? statusCode,
      }) {
    return ApiResponse<T>(
      success: true,
      message: json['message'] ?? '',
      data: parser(json), // 👈 poora json yahin parse hoga
      statusCode: statusCode,
    );
  }
}
