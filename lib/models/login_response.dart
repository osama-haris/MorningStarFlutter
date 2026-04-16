import 'package:morningstar/models/requests/login_data.dart';

class LoginResponse {
  final String message;
  final LoginData? data;
  final String accessToken;
  final String refreshToken;

  LoginResponse({
    required this.message,
    required this.data,
    required this.accessToken,
    required this.refreshToken,
  });

  // Null-safe fromJson
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    print("LOGIN RESPONSE JSON 🔥: $json");

    return LoginResponse(

      message: json['message'] ?? '',
      data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
    );


  }
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'data': data?.toJson(),
      'access_token': accessToken,
      'refresh_token': refreshToken,
    };
  }
}