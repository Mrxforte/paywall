enum SubscriptionType {
  free,
  monthly,
  yearly,
}

class Subscription {
  final SubscriptionType type;
  final DateTime? purchaseDate;

  Subscription({
    required this.type,
    this.purchaseDate,
  });

  bool get isPremium => type == SubscriptionType.monthly || type == SubscriptionType.yearly;

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      type: SubscriptionType.values[json['type'] ?? 0],
      purchaseDate: json['purchaseDate'] != null ? DateTime.parse(json['purchaseDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type.index,
      'purchaseDate': purchaseDate?.toIso8601String(),
    };
  }
}
