import 'Property.dart';

class ApplicationResponse {
  final int id;
  final int propertyId;
  final int inspectorId;
  final String status;
  final DateTime appliedAt;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Property property;

  ApplicationResponse({
    required this.id,
    required this.propertyId,
    required this.inspectorId,
    required this.status,
    required this.appliedAt,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.property,
  });

  factory ApplicationResponse.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(String? value) =>
        value == null ? DateTime.now() : DateTime.parse(value);

    return ApplicationResponse(
      id: json['id'] ?? 0,
      propertyId: json['property_id'] ?? 0,
      inspectorId: json['inspector_id'] ?? 0,
      status: json['status'] ?? '',
      appliedAt: parseDate(json['applied_at']),
      isActive: json['is_active'] ?? false,
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
      property: Property.fromJson(json['property'] ?? {}),
    );
  }
}