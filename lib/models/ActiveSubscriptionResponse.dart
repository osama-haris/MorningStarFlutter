
import 'ActiveSubscription.dart';

class ActiveSubscriptionResponse {
  final String message;
  final ActiveSubscription? data;

  ActiveSubscriptionResponse({
    required this.message,
    required this.data,
  });

  factory ActiveSubscriptionResponse.fromJson(Map<String, dynamic> json) {
    return ActiveSubscriptionResponse(
      message: json['message'] ?? '',
      data: json['data'] != null ? ActiveSubscription.fromJson(json['data']) : null,
    );
  }
}