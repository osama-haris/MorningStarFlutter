import 'Capabilities.dart';

class Package {
  final int id;
  final String title;
  final String productId;
  final String priceId;
  final num price;
  final String type;
  final int durationInDays;
  final String duration;
  final Capabilities capabilities;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Package({
    required this.id,
    required this.title,
    required this.productId,
    required this.priceId,
    required this.price,
    required this.type,
    required this.durationInDays,
    required this.duration,
    required this.capabilities,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      productId: json['product_id'] ?? '',
      priceId: json['price_id'] ?? '',
      price: json['price'] ?? 0,
      type: json['type'] ?? '',
      durationInDays: json['duration_in_days'] ?? 0,
      duration: json['duration'] ?? '',
      capabilities: Capabilities.fromJson(json['capabilities'] ?? {}),
      isActive: json['is_active'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}