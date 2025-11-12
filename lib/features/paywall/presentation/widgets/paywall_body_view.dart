import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/constants/assets.dart';
import 'package:plant_app/core/localization/locale_keys.g.dart';
import 'package:plant_app/core/routing/app_router.dart';
import 'package:plant_app/extensions/list_extension.dart';
import 'package:plant_app/features/common/presentation/widgets/expanded_elevated_button.dart';
import 'package:plant_app/features/paywall/presentation/cubit/paywall_cubit.dart';
import 'package:plant_app/features/paywall/presentation/widgets/feature_card.dart';
import 'package:plant_app/features/paywall/presentation/widgets/subscription_plan_card.dart';

class PaywallBodyView extends StatelessWidget {
  const PaywallBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 356.h,
      left: 0,
      right: 0,
      bottom: 0,
      child: const SingleChildScrollView(
        child: Column(
          children: [
            _Features(),
            _SubscriptionPlans(),
            _SubscriptionButton(),
            _TrialInfoText(),
            _FooterLinks(),
          ],
        ),
      ),
    );
  }
}

class _Features extends StatelessWidget {
  const _Features();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          children: [
            FeatureCard(
              icon: Assets.scannerIcon,
              title: LocaleKeys.paywall_feature_unlimited_title.tr(),
              subtitle: LocaleKeys.paywall_feature_unlimited_subtitle.tr(),
            ),
            FeatureCard(
              icon: Assets.speedometerIcon,
              title: LocaleKeys.paywall_feature_faster_title.tr(),
              subtitle: LocaleKeys.paywall_feature_faster_subtitle.tr(),
            ),
            FeatureCard(
              icon: Assets.speedometerIcon,
              title: LocaleKeys.paywall_feature_faster_title.tr(),
              subtitle: LocaleKeys.paywall_feature_faster_subtitle.tr(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionPlans extends StatelessWidget {
  const _SubscriptionPlans();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaywallCubit, PaywallState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            spacing: 12.h,
            children: state.plans
                .map(
                  (plan) => SubscriptionPlanCard(
                    plan: plan,
                    onTap: () {
                      context.read<PaywallCubit>().selectPlan(plan.type);
                    },
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

class _SubscriptionButton extends StatelessWidget {
  const _SubscriptionButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: ExpandedElevatedButton(
        text: LocaleKeys.paywall_try_free_button.tr(),
        onPressed: () => context.router.push(const DashboardRoute()),
      ),
    );
  }
}

class _TrialInfoText extends StatelessWidget {
  const _TrialInfoText();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Text(
        LocaleKeys.paywall_trial_text.tr(),
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white.withAlpha(179), fontSize: 9.sp, fontWeight: FontWeight.w300),
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks();

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white.withAlpha(128));

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8.w,
      children: [
        Text(LocaleKeys.paywall_terms.tr(), style: textStyle),
        Text(LocaleKeys.paywall_privacy.tr(), style: textStyle),
        Text(LocaleKeys.paywall_restore.tr(), style: textStyle),
      ].superJoin(Text('•', style: textStyle)),
    );
  }
}
