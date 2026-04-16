
import 'SubscriptionPackage.dart';

class Subscription {
  final int id;
  final int packageId;
  final int userId;
  final String status;
  final DateTime? purchaseDate;
  final String type;
  final DateTime? createdAt;
  final SubscriptionPackage? package;

  Subscription({
    required this.id,
    required this.packageId,
    required this.userId,
    required this.status,
    this.purchaseDate,
    required this.type,
    this.createdAt,
    this.package,
  });

  factory Subscription.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Subscription(
        id: 0,
        packageId: 0,
        userId: 0,
        status: '',
        type: '',
        purchaseDate: null,
        createdAt: null,
        package: null,
      );
    }
    return Subscription(
      id: json['id'] ?? 0,
      packageId: json['package_id'] ?? 0,
      userId: json['user_id'] ?? 0,
      status: json['status'] ?? '',
      purchaseDate: json['purchase_date'] != null
          ? DateTime.tryParse(json['purchase_date'])
          : null,
      type: json['type'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      package: json['package'] != null
          ? SubscriptionPackage.fromJson(json['package'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'package_id': packageId,
    'user_id': userId,
    'status': status,
    'purchase_date': purchaseDate?.toIso8601String(),
    'type': type,
    'created_at': createdAt?.toIso8601String(),
    'package': package?.toJson(),
  };
}