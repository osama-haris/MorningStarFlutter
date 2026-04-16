import 'package:equatable/equatable.dart';

abstract class PurchaseSubscriptionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}


class purchaseSubscriptionRequest extends PurchaseSubscriptionEvent {
  final int packageID;
  final String? payment_methodID;

  purchaseSubscriptionRequest({required this.packageID, this.payment_methodID});

  factory purchaseSubscriptionRequest.fromJson(Map<String, dynamic> json) {
    return purchaseSubscriptionRequest(
      packageID: json['package_id'] ?? 0,
      payment_methodID: json['payment_method_id'],
    );
  }
  Map<String, dynamic> toJson() {
    return {"package_id": packageID, "payment_method_id": payment_methodID};
  }
}
