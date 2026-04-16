class purchaseSubscriptionRequest {
  final int packageID;
  final String? payment_methodID;

  purchaseSubscriptionRequest({required this.packageID, this.payment_methodID});

  factory purchaseSubscriptionRequest.fromJson(Map<String, dynamic> json) {
    return purchaseSubscriptionRequest(
      packageID: json['package_id'] ?? 0,
      payment_methodID: json['payment_method_id'],
    );
  }
}
