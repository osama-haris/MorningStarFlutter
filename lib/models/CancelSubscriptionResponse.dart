class CancelSubscriptionResponse {
  final String message;
  final SubscriptionData data;

  CancelSubscriptionResponse({
    required this.message,
    required this.data,
  });

  factory CancelSubscriptionResponse.fromJson(Map<String, dynamic> json) {
    return CancelSubscriptionResponse(
      message: json['message'] ?? '',
      data: SubscriptionData.fromJson(json['data']),
    );
  }
}

class SubscriptionData {
  final int id;
  final int userId;
  final int packageId;
  final String productId;
  final String transactionId;
  final String subscribeId;
  final String purchaseDate;
  final String expiresAt;
  final String cancellationDate;
  final int renewalCount;
  final String price;
  final String currency;
  final bool isLatest;
  final String status;
  final bool autoRenew;
  final String type;
  final PackageSnapshot packageSnapshot;
  final String createdAt;
  final String updatedAt;

  SubscriptionData({
    required this.id,
    required this.userId,
    required this.packageId,
    required this.productId,
    required this.transactionId,
    required this.subscribeId,
    required this.purchaseDate,
    required this.expiresAt,
    required this.cancellationDate,
    required this.renewalCount,
    required this.price,
    required this.currency,
    required this.isLatest,
    required this.status,
    required this.autoRenew,
    required this.type,
    required this.packageSnapshot,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubscriptionData.fromJson(Map<String, dynamic> json) {
    return SubscriptionData(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      packageId: json['package_id'] ?? 0,
      productId: json['product_id'] ?? '',
      transactionId: json['transaction_id'] ?? '',
      subscribeId: json['subscribe_id'] ?? '',
      purchaseDate: json['purchase_date'] ?? '',
      expiresAt: json['expires_at'] ?? '',
      cancellationDate: json['cancellation_date'] ?? '',
      renewalCount: json['renewal_count'] ?? 0,
      price: json['price'] ?? '',
      currency: json['currency'] ?? '',
      isLatest: json['is_latest'] ?? false,
      status: json['status'] ?? '',
      autoRenew: json['auto_renew'] ?? false,
      type: json['type'] ?? '',
      packageSnapshot: PackageSnapshot.fromJson(json['package_snapshot']),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}

class PackageSnapshot {
  final int id;
  final String type;
  final int price;
  final String title;
  final String duration;
  final String priceId;
  final String createdAt;
  final bool isActive;
  final String updatedAt;
  final String productId;
  final Capabilities capabilities;
  final int durationInDays;

  PackageSnapshot({
    required this.id,
    required this.type,
    required this.price,
    required this.title,
    required this.duration,
    required this.priceId,
    required this.createdAt,
    required this.isActive,
    required this.updatedAt,
    required this.productId,
    required this.capabilities,
    required this.durationInDays,
  });

  factory PackageSnapshot.fromJson(Map<String, dynamic> json) {
    return PackageSnapshot(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      price: json['price'] ?? 0,
      title: json['title'] ?? '',
      duration: json['duration'] ?? '',
      priceId: json['price_id'] ?? '',
      createdAt: json['createdAt'] ?? '',
      isActive: json['is_active'] ?? false,
      updatedAt: json['updatedAt'] ?? '',
      productId: json['product_id'] ?? '',
      capabilities: Capabilities.fromJson(json['capabilities']),
      durationInDays: json['duration_in_days'] ?? 0,
    );
  }
}

class Capabilities {
  final bool canInspect;

  Capabilities({
    required this.canInspect,
  });

  factory Capabilities.fromJson(Map<String, dynamic> json) {
    return Capabilities(
      canInspect: json['canInspect'] ?? false,
    );
  }
}