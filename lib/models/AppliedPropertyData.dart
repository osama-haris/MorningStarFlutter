class AppliedPropertyData {
  final String? appliedAt;
  final bool isActive;
  final int id;
  final int propertyId;
  final int inspectorId;
  final String status;
  final String? updatedAt;
  final String? createdAt;

  AppliedPropertyData({
    this.appliedAt,
    required this.isActive,
    required this.id,
    required this.propertyId,
    required this.inspectorId,
    required this.status,
    this.updatedAt,
    this.createdAt,
  });

  factory AppliedPropertyData.fromJson(Map<String, dynamic> json) {
    return AppliedPropertyData(
      appliedAt: json['applied_at'],
      isActive: json['is_active'] ?? false,
      id: json['id'] ?? 0,
      propertyId: json['property_id'] ?? 0,
      inspectorId: json['inspector_id'] ?? 0,
      status: json['status'] ?? '',
      updatedAt: json['updatedAt'],
      createdAt: json['createdAt'],
    );
  }
}