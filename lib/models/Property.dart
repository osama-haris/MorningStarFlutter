import 'package:morningstar/models/requests/login_data.dart';


class Property {
  final int id;
  final String companyName;
  final String propertyAddress;
  final String buildingOccupancyType;
  final String propertyType;
  final int floors;
  final String type;
  final String typeOfService;
  final int userId;
  final String assignmentStatus;
  final DateTime? assignedAt;
  final DateTime? respondedAt;
  final DateTime? inspectionDate;
  final String otpCode;
  final int? inspectorId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final LoginData user;

  Property({
    required this.id,
    required this.companyName,
    required this.propertyAddress,
    required this.buildingOccupancyType,
    required this.propertyType,
    required this.floors,
    required this.type,
    required this.typeOfService,
    required this.userId,
    required this.assignmentStatus,
    this.assignedAt,
    this.respondedAt,
    this.inspectionDate,
    required this.otpCode,
    this.inspectorId,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(String? value) =>
        value == null ? null : DateTime.tryParse(value);

    return Property(
      id: json['id'] ?? 0,
      companyName: json['company_name'] ?? '',
      propertyAddress: json['property_address'] ?? '',
      buildingOccupancyType: json['building_occupancy_type'] ?? '',
      propertyType: json['property_type'] ?? '',
      floors: json['floors'] ?? 0,
      type: json['type'] ?? '',
      typeOfService: json['type_of_service'] ?? '',
      userId: json['user_id'] ?? 0,
      assignmentStatus: json['assignment_status'] ?? '',
      assignedAt: parseDate(json['assigned_at']),
      respondedAt: parseDate(json['responded_at']),
      inspectionDate: parseDate(json['inspection_date']),
      otpCode: json['otp_code'] ?? '',
      inspectorId: json['inspector_id'],
      createdAt: parseDate(json['createdAt']) ?? DateTime.now(),
      updatedAt: parseDate(json['updatedAt']) ?? DateTime.now(),
      user: json['user'] != null
          ? LoginData.fromJson(json['user'])
          : LoginData.empty(),
    );
  }
}