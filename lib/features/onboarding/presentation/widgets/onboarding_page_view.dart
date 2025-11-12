import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/constants/assets.dart';
import 'package:plant_app/core/core.dart';
import 'package:plant_app/features/common/presentation/widgets/localized_rich_text.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({
    required this.imagePath,
    required this.title,
    required this.titleNamedArgs,
    this.titleStyle,
    this.subtitle,
    super.key,
  });

  factory OnboardingPageView.page1({TextStyle? titleStyle}) {
    return OnboardingPageView(
      imagePath: Assets.onboardingImage1,
      title: LocaleKeys.onboarding_title_1.tr(),
      titleStyle: titleStyle,
      titleNamedArgs: [
        LocalizedRichTextNamedArg(
          name: 'app_name',
          value: LocaleKeys.common_app_name.tr(),
          textStyle: titleStyle?.copyWith(fontWeight: FontWeight.w400),
        ),
      ],
      subtitle: LocaleKeys.onboarding_subtitle_1.tr(),
    );
  }

  factory OnboardingPageView.page2({TextStyle? argsTitleStyle}) {
    return OnboardingPageView(
      imagePath: Assets.onboardingImage2,
      title: LocaleKeys.onboarding_title_2.tr(),
      titleNamedArgs: [
        LocalizedRichTextNamedArg(
          name: 'identify',
          value: LocaleKeys.onboarding_identify.tr(),
          textStyle: argsTitleStyle,
        ),
      ],
    );
  }

  factory OnboardingPageView.page3({TextStyle? argsTitleStyle}) {
    return OnboardingPageView(
      imagePath: Assets.onboardingImage3,
      title: LocaleKeys.onboarding_title_3.tr(),
      titleNamedArgs: [
        LocalizedRichTextNamedArg(
          name: 'care_guides',
          value: LocaleKeys.onboarding_care_guides.tr(),
          textStyle: argsTitleStyle,
        ),
      ],
    );
  }

  final String imagePath;
  final String title;
  final TextStyle? titleStyle;
  final List<LocalizedRichTextNamedArg> titleNamedArgs;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Image.asset(
              imagePath,
              width: 360.w,
              height: 670.h,
            ),
            Positioned(
              top: 46.h,
              left: 20.w,
              right: 20.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LocalizedRichText(
                    title,
                    style:
                        titleStyle ?? Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w500),
                    namedArgs: titleNamedArgs,
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: 8.h),
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.titleSmall,
                      maxLines: 2,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
