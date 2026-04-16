class Capabilities {
  final bool canInspect;

  Capabilities({required this.canInspect});

  factory Capabilities.fromJson(Map<String, dynamic> json) {
    return Capabilities(
      canInspect: json['canInspect'] ?? false,
    );
  }
}