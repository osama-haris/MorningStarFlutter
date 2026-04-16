import '../Role.dart';
import '../Subscription.dart';
import '../UserMeta.dart';

class LoginData {
  int id;
  String email;
  String fullName;
  String? picture;
  String? phone;
  String? accountType;
  bool isActive;
  bool isNotification;
  Role? role;
  List<UserMeta>? userMeta;
  bool profileComplete;
  DateTime? createdAt;
  DateTime? updatedAt;
  Subscription? subscription;


  LoginData({
    required this.id,
    required this.email,
    required this.fullName,
    this.picture,
    this.phone,
    this.accountType,
    required this.isActive,
    required this.isNotification,
    this.role,
    this.userMeta,
    required this.profileComplete,
    this.createdAt,
    this.updatedAt,
    this.subscription,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      fullName: json['full_name'] ?? '',
      picture: json['picture'],
      phone: json['phone'],
      accountType: json['account_type'],

      // 🔥 IMPORTANT FIX
      isActive: json['is_active'] ?? false,
      isNotification: json['is_notification'] ?? false,
      profileComplete: json['profile_complete'] ?? false,
        subscription: json['subscription'] != null
            ? Subscription.fromJson(json['subscription'])
            : null,

      role: json['role'] != null ? Role.fromJson(json['role']) : null,

      userMeta: json['userMeta'] != null
          ? (json['userMeta'] as List)
          .map((e) => UserMeta.fromJson(e))
          .toList()
          : null,

      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'picture': picture,
      'phone': phone,
      'account_type': accountType,
      'is_active': isActive,
      'is_notification': isNotification,
      'profile_complete': profileComplete,
      'role': role?.toJson(),
      'userMeta': userMeta?.map((e) => e.toJson()).toList(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
        'subscription': subscription?.toJson(),
    };
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }

  /// fallback user (jab API null ho)
  factory LoginData.empty() {
    return LoginData(
      id: 0,
      email: '',
      fullName: '',
      isActive: false,
      isNotification: false,
      profileComplete: false,
    );
  }
}
