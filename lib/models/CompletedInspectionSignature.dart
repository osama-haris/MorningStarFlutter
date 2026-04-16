class CompletedInspectionSignature {
  int inspectionID;
  String propertyID;
  String assignmentStatus;

  CompletedInspectionSignature({
    required this.inspectionID,
    required this.propertyID,
    required this.assignmentStatus,
  });

  factory CompletedInspectionSignature.fromJson(Map<String, dynamic> json) {
    return CompletedInspectionSignature(
      inspectionID: json['inspection_id'] ?? 0,
      propertyID: json['property_id'] ?? '',
      assignmentStatus: json['assignment_status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'inspection_id': inspectionID,
      'property_id': propertyID,
      'assignment_status': assignmentStatus,
    };
  }
}
