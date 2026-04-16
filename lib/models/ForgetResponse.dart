import 'package:morningstar/models/requests/login_data.dart';

class ForgetResponse {
  final String email;
  final String otp;

  ForgetResponse({required this.email, required this.otp});

  factory ForgetResponse.fromJson(Map<String, dynamic> json) {
    return ForgetResponse(email: json['email'] ?? '', otp: json['otp'] ?? '');
  }
}
