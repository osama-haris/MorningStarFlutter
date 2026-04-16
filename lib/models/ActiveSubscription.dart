import 'Package.dart';

class ActiveSubscription {
  final int id;
  final int userId;
  final int packageId;
  final String? productId;
  final String? transactionId;
  final String? subscribeId;
  final DateTime? purchaseDate;
  final DateTime? expiresAt;
  final DateTime? cancellationDate;
  final int renewalCount;
  final String price;
  final String currency;
  final bool isLatest;
  final String status;
  final bool autoRenew;
  final String type;
  final Package? packageSnapshot;
  final Package? package;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ActiveSubscription({
    required this.id,
    required this.userId,
    required this.packageId,
    this.productId,
    this.transactionId,
    this.subscribeId,
    this.purchaseDate,
    this.expiresAt,
    this.cancellationDate,
    required this.renewalCount,
    required this.price,
    required this.currency,
    required this.isLatest,
    required this.status,
    required this.autoRenew,
    required this.type,
    this.packageSnapshot,
    this.package,
    this.createdAt,
    this.updatedAt,
  });

  factory ActiveSubscription.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic v) =>
        v == null ? null : DateTime.tryParse(v.toString());
    return ActiveSubscription(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      packageId: json['package_id'] ?? 0,
      productId: json['product_id'],
      transactionId: json['transaction_id'],
      subscribeId: json['subscribe_id'],
      purchaseDate: parseDate(json['purchase_date']),
      expiresAt: parseDate(json['expires_at']),
      cancellationDate: parseDate(json['cancellation_date']),
      renewalCount: json['renewal_count'] ?? 0,
      price: json['price']?.toString() ?? '0',
      currency: json['currency'] ?? '',
      isLatest: json['is_latest'] ?? false,
      status: json['status'] ?? '',
      autoRenew: json['auto_renew'] ?? false,
      type: json['type'] ?? '',
      packageSnapshot:
          json['package_snapshot'] != null
              ? Package.fromJson(json['package_snapshot'])
              : null,
      package:
          json['package'] != null ? Package.fromJson(json['package']) : null,
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
    );
  }
}
