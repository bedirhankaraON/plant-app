import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/app.dart';
import 'package:plant_app/constants/assets.dart';
import 'package:plant_app/core/localization/locale_keys.g.dart';
import 'package:plant_app/core/routing/app_router.dart';
import 'package:plant_app/features/common/presentation/widgets/expanded_elevated_button.dart';
import 'package:plant_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/dot_indicator.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/footer_text_widget.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/onboarding_page_view.dart';

@RoutePage()
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OnboardingCubit>(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _precacheImages();
  }

  Future<void> _precacheImages() async {
    [
      Assets.onboardingBackground,
      Assets.onboardingImage1,
      Assets.onboardingImage2,
      Assets.onboardingImage3,
    ].map(
      (imagePath) => precacheImage(AssetImage(imagePath), context),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.headlineLarge;

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<OnboardingCubit, OnboardingState>(
        listener: (context, state) => onPageChanged(state),
        builder: (context, state) {
          return Stack(
            children: [
              if (state.currentPage == 0)
                Positioned.fill(
                  child: Image.asset(
                    Assets.onboardingBackground,
                    fit: BoxFit.cover,
                  ),
                ),
              Stack(
                children: [
                  PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      context.read<OnboardingCubit>().onPageChanged(index);
                    },
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      OnboardingPageView.page1(
                        titleStyle: titleStyle,
                      ),
                      OnboardingPageView.page2(
                        argsTitleStyle: titleStyle?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      OnboardingPageView.page3(
                        argsTitleStyle: titleStyle?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  Positioned(
                    bottom: MediaQuery.of(context).viewInsets.bottom + 74.h,
                    left: 20.w,
                    right: 20.w,
                    child: ExpandedElevatedButton(
                      text: state.currentPage == 0
                          ? LocaleKeys.onboarding_get_started.tr()
                          : LocaleKeys.common_continue.tr(),
                      onPressed: () {
                        final cubit = context.read<OnboardingCubit>();
                        if (state.currentPage == 2) {
                          context.router.push(const PaywallRoute());
                        } else {
                          cubit.nextPage();
                        }
                      },
                    ),
                  ),
                  if (state.currentPage == 0) const FooterTextWidget() else const DotIndicator(),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  void onPageChanged(OnboardingState state) {
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        state.currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}
