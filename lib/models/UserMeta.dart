import 'Meta.dart';

class UserMeta {
  int? id;
  int? userId;
  Meta? meta;
  DateTime? createdAt;
  DateTime? updatedAt;

  UserMeta({
    this.id,
    this.userId,
    this.meta,
    this.createdAt,
    this.updatedAt,
  });

  factory UserMeta.fromJson(Map<String, dynamic> json) {
    return UserMeta(
      id: json['id'],
      userId: json['user_id'],
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,

      // ✅ API me camelCase hai
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
    );
  }

  // ✅ ADD THIS
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'meta': meta?.toJson(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value);
    } catch (_) {
      return null;
    }
  }
}
