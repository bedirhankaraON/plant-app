enum SubscriptionPlanType {
  month,
  year,
}

class SubscriptionPlan {
  const SubscriptionPlan({
    required this.type,
    required this.title,
    required this.price,
    this.badge,
    this.isSelected = false,
  });

  final SubscriptionPlanType type;
  final String title;
  final String price;
  final String? badge;
  final bool isSelected;

  SubscriptionPlan copyWith({
    SubscriptionPlanType? type,
    String? title,
    String? price,
    String? badge,
    bool? isSelected,
  }) {
    return SubscriptionPlan(
      type: type ?? this.type,
      title: title ?? this.title,
      price: price ?? this.price,
      badge: badge ?? this.badge,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
