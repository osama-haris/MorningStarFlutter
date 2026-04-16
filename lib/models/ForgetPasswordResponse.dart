import 'package:morningstar/models/ForgetResponse.dart';

class ForgetPasswordResponse {
  final String message;
  final String email;
  final String otp;

  // final ForgetResponse data;

  ForgetPasswordResponse({
    required this.message,
    required this.email,
    required this.otp,
  });

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordResponse(
      message: json['message'] ?? '',
      email: json['email'] ?? '',
      otp: json['otp'] ?? '',
      //
      // data: ForgetResponse.fromJson(json['data']),
    );
  }
}
