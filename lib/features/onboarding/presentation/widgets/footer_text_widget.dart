import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/core/core.dart';
import 'package:plant_app/features/common/presentation/widgets/localized_rich_text.dart';

class FooterTextWidget extends StatelessWidget {
  const FooterTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: MediaQuery.of(context).viewInsets.bottom + 28.h,
      left: 64.w,
      right: 64.w,
      child: LocalizedRichText(
        LocaleKeys.onboarding_terms_text.tr(),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelSmall,
        namedArgs: [
          LocalizedRichTextNamedArg(
            name: 'terms',
            value: LocaleKeys.onboarding_terms.tr(),
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  decoration: TextDecoration.underline,
                ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // Description: This is the terms of use page.But it wasnt in the case.
                // Navigator.push(context, MaterialPageRoute(builder: (context) => TermsOfUsePage()));
              },
          ),
          LocalizedRichTextNamedArg(
            name: 'privacy',
            value: LocaleKeys.onboarding_privacy.tr(),
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  decoration: TextDecoration.underline,
                ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // Description: This is the privacy policy page.But it wasnt in the case.
                // Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicyPage()));
              },
          ),
        ],
      ),
    );
  }
}
