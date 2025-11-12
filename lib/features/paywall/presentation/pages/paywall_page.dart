import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/app.dart';
import 'package:plant_app/constants/assets.dart';
import 'package:plant_app/core/routing/app_router.dart';
import 'package:plant_app/features/paywall/presentation/cubit/paywall_cubit.dart';
import 'package:plant_app/features/paywall/presentation/widgets/paywall_body_view.dart';
import 'package:plant_app/features/paywall/presentation/widgets/paywall_header.dart';

@RoutePage()
class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => getIt<PaywallCubit>(), child: const _PaywallView());
  }
}

class _PaywallView extends StatelessWidget {
  const _PaywallView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      body: const SizedBox.expand(
        child: Stack(
          children: [
            _PlantImage(),
            _CloseButton(),
            PaywallHeader(),
            PaywallBodyView(),
          ],
        ),
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 38.h,
      right: 20.w,
      child: GestureDetector(
        onTap: () => context.router.push(const DashboardRoute()),
        child: SizedBox(
          width: 24.w,
          height: 24.h,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.black.withAlpha(102), shape: BoxShape.circle),
            child: Icon(Icons.close, color: Colors.white, size: 12.sp),
          ),
        ),
      ),
    );
  }
}

class _PlantImage extends StatelessWidget {
  const _PlantImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(Assets.paywallBackground, width: 360.w, height: 465.h, fit: BoxFit.contain);
  }
}
