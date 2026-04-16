class SubscriptionPackage {
  final int id;
  final String title;
  final String type;
  final String duration;
  final num price;


  SubscriptionPackage({
    required this.id,
    required this.title,
    required this.type,
    required this.duration,
    required this.price,
  });

  factory SubscriptionPackage.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return SubscriptionPackage(
        id: 0,
        title: '',
        type: '',
        duration: '',
        price: 0,
      );
    }
    return SubscriptionPackage(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      duration: json['duration'] ?? '',
      price: json['price'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'type': type,
    'duration': duration,
    'price': price,
  };
}