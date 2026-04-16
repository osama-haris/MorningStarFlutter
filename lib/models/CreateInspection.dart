class CreateInspection {
  int id;

  CreateInspection({required this.id});

  factory CreateInspection.fromJson(Map<String, dynamic> json) {
    return CreateInspection(id: json['inspection_id'] ?? 0);
  }

  Map<String, dynamic> toJson() {
    return {'inspection_id': id};
  }
}
