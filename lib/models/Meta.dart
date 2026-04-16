class Meta {
  String? licenseId;
  List<String>? certificates;

  Meta({this.licenseId, this.certificates});

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      licenseId: json['license_id'],
      certificates:
          json['certificates'] != null
              ? List<String>.from(json['certificates'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'license_id': licenseId, 'certificates': certificates};
  }
}
