import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/constants/assets.dart';
import 'package:plant_app/core/localization/locale_keys.g.dart';

class PaywallHeader extends StatelessWidget {
  const PaywallHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 276.h,
      left: 20.w,
      right: 20.w,
      child: const Column(
        children: [
          _Title(),
          _Subtitle(),
        ],
      ),
    );
  }
}

class _Subtitle extends StatelessWidget {
  const _Subtitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          LocaleKeys.paywall_subtitle.tr(),
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white.withAlpha(179)),
        ),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          Assets.paywallLogo,
          width: 130.w,
          height: 32.h,
        ),
        Padding(
          padding: EdgeInsets.only(left: 6.w),
          child: Text(
            LocaleKeys.paywall_title_premium.tr(),
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
      ],
    );
  }
}
