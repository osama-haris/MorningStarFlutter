import 'UserMeta.dart';

class SocailUserResponse {
  final User user;
  final Subscription? subscription;

  SocailUserResponse({required this.user, required this.subscription});

  factory SocailUserResponse.fromJson(Map<String, dynamic> json) {
    return SocailUserResponse(
      user: User.fromJson(json['user']),
      subscription: Subscription.fromJson(json['subscription']),
    );
  }

  Map<String, dynamic> toJson() {
    return {"user": user.toJson(), "subscription": subscription?.toJson()};
  }
}

class User {
  final int id;
  final String fullName;
  final String email;
  final int roleId;
  final String? picture;
  final String accountType;
  final String? customerId;
  final String? phone;
  final List<String> fcmToken;
  final bool isNotification;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  List<UserMeta>? userMeta;

  // final List<dynamic> userMeta;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.roleId,
    this.picture,
    required this.accountType,
    this.customerId,
    this.phone,
    required this.fcmToken,
    required this.isNotification,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.userMeta,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
      roleId: json['role_id'] ?? 0,
      picture: json['picture'],
      accountType: json['account_type'] ?? '',
      customerId: json['customer_id'],
      phone: json['phone'],
      fcmToken:
          json['fcm_token'] != null ? List<String>.from(json['fcm_token']) : [],
      isNotification: json['is_notification'] ?? false,
      isActive: json['is_active'] ?? false,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      userMeta:
          json['user_meta'] != null
              ? (json['user_meta'] as List)
                  .map((e) => UserMeta.fromJson(e))
                  .toList()
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "full_name": fullName,
      "email": email,
      "role_id": roleId,
      "picture": picture,
      "account_type": accountType,
      "customer_id": customerId,
      "phone": phone,
      "fcm_token": fcmToken,
      "is_notification": isNotification,
      "is_active": isActive,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "user_meta": userMeta,
    };
  }
}

class Subscription {
  final int id;
  final int packageId;
  final int userId;
  final String status;
  final String purchaseDate;
  final String type;
  final String createdAt;
  final Package package;

  Subscription({
    required this.id,
    required this.packageId,
    required this.userId,
    required this.status,
    required this.purchaseDate,
    required this.type,
    required this.createdAt,
    required this.package,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'],
      packageId: json['package_id'],
      userId: json['user_id'],
      status: json['status'] ?? '',
      purchaseDate: json['purchase_date'] ?? '',
      type: json['type'] ?? '',
      createdAt: json['created_at'] ?? '',
      package: Package.fromJson(json['package']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "package_id": packageId,
      "user_id": userId,
      "status": status,
      "purchase_date": purchaseDate,
      "type": type,
      "created_at": createdAt,
      "package": package.toJson(),
    };
  }
}

class Package {
  final int id;
  final String title;
  final String type;
  final String duration;
  final int price;

  Package({
    required this.id,
    required this.title,
    required this.type,
    required this.duration,
    required this.price,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      id: json['id'],
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      duration: json['duration'] ?? '',
      price: json['price'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "type": type,
      "duration": duration,
      "price": price,
    };
  }
}
