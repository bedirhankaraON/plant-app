import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/core/localization/locale_keys.g.dart';

class TrialText extends StatelessWidget {
  const TrialText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      LocaleKeys.paywall_trial_text.tr(),
      style: TextStyle(
        fontSize: 11.sp,
        color: Colors.white.withAlpha(153),
      ),
      textAlign: TextAlign.center,
    );
  }
}
