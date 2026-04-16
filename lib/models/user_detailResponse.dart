import 'SocailUserResponse.dart';

class UserDetailResponse {
  User user;
  final Subscription subscription;

  UserDetailResponse({required this.user, required this.subscription});

  factory UserDetailResponse.fromJson(Map<String, dynamic> json) {
    return UserDetailResponse(
      user: User.fromJson(json['user']),
      subscription: Subscription.fromJson(json['subscription']),

    );
  }

  Map<String, dynamic> toJson() {
    return {'user': user.toJson(),
      "subscription": subscription.toJson(),
    };
  }
}

class User {
  int id;
  String fullName;
  String email;
  int roleId;
  String picture;
  String accountType;
  dynamic customerId;
  String phone;
  List<String> fcmToken;
  bool isNotification;
  bool isActive;
  DateTime createdAt;
  DateTime updatedAt;
  List<UserMeta> userMeta;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.roleId,
    required this.picture,
    required this.accountType,
    required this.customerId,
    required this.phone,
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
      fullName: json['full_name'],
      email: json['email'],
      roleId: json['role_id'],
      picture: json['picture'],
      accountType: json['account_type'],
      customerId: json['customer_id'],
      phone: json['phone'],
      fcmToken: List<String>.from(json['fcm_token'] ?? []),
      isNotification: json['is_notification'],
      isActive: json['is_active'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      userMeta: (json['user_meta'] as List<dynamic>)
          .map((e) => UserMeta.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'role_id': roleId,
      'picture': picture,
      'account_type': accountType,
      'customer_id': customerId,
      'phone': phone,
      'fcm_token': fcmToken,
      'is_notification': isNotification,
      'is_active': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'user_meta': userMeta.map((e) => e.toJson()).toList(),
    };
  }
}

class UserMeta {
  int id;
  int userId;
  Meta meta;
  DateTime createdAt;
  DateTime updatedAt;

  UserMeta({
    required this.id,
    required this.userId,
    required this.meta,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserMeta.fromJson(Map<String, dynamic> json) {
    return UserMeta(
      id: json['id'],
      userId: json['user_id'],
      meta: Meta.fromJson(json['meta']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'meta': meta.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class Meta {
  String licenseId;
  List<String> certificates;

  Meta({required this.licenseId, required this.certificates});

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      licenseId: json['license_id'],
      certificates: List<String>.from(json['certificates'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'license_id': licenseId,
      'certificates': certificates,
    };
  }
}
