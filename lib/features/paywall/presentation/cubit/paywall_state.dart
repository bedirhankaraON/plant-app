part of 'paywall_cubit.dart';

class PaywallState extends Equatable {
  const PaywallState({
    required this.selectedPlan,
    required this.plans,
  });

  final SubscriptionPlanType selectedPlan;
  final List<SubscriptionPlan> plans;

  PaywallState copyWith({
    SubscriptionPlanType? selectedPlan,
    List<SubscriptionPlan>? plans,
  }) {
    return PaywallState(
      selectedPlan: selectedPlan ?? this.selectedPlan,
      plans: plans ?? this.plans,
    );
  }

  @override
  List<Object> get props => [selectedPlan, plans];
}
