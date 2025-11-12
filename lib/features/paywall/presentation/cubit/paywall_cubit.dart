import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';

part 'paywall_state.dart';

@injectable
class PaywallCubit extends Cubit<PaywallState> {
  PaywallCubit()
    : super(
        const PaywallState(
          selectedPlan: SubscriptionPlanType.year,
          plans: [
            SubscriptionPlan(
              type: SubscriptionPlanType.month,
              title: '1 Month',
              price: r'$2.99/month, auto renewable',
            ),
            SubscriptionPlan(
              type: SubscriptionPlanType.year,
              title: '1 Year',
              price: r'First 3 days free, then $529,99/year',
              badge: 'Save 50%',
              isSelected: true,
            ),
          ],
        ),
      );

  void selectPlan(SubscriptionPlanType planType) {
    final updatedPlans = state.plans.map((plan) {
      return plan.copyWith(
        isSelected: plan.type == planType,
      );
    }).toList();

    emit(
      state.copyWith(
        selectedPlan: planType,
        plans: updatedPlans,
      ),
    );
  }
}
