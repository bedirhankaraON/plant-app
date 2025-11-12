import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/constants/assets.dart';
import 'package:plant_app/core/localization/locale_keys.g.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: _NavItem(
                    icon: Assets.dashboardHomeIcon,
                    title: LocaleKeys.dashboard_home.tr(),
                    isSelected: true,
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    icon: Assets.dashboardDiagnoseIcon,
                    title: LocaleKeys.dashboard_diagnose.tr(),
                    isSelected: false,
                  ),
                ),
                SizedBox(width: 66.w),
                Expanded(
                  child: _NavItem(
                    icon: Assets.dashboardMyGardenIcon,
                    title: LocaleKeys.dashboard_my_garden.tr(),
                    isSelected: false,
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    icon: Assets.profileIcon,
                    title: LocaleKeys.dashboard_profile.tr(),
                    isSelected: false,
                  ),
                ),
              ],
            ),
            Center(
              child: Transform.translate(
                offset: Offset(0, -40.h),
                child: SizedBox(
                  width: 66.w,
                  height: 66.h,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(
                        side: BorderSide(
                          color: Colors.white.withAlpha(62),
                          width: 4,
                        ),
                      ),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.primary,
                            const Color(0xFF2CCC80),
                          ],
                        ),
                      ),
                      child: Image.asset(
                        Assets.dashboardScanIcon,
                        width: 26.w,
                        height: 26.h,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.title,
    required this.isSelected,
  });

  final String icon;
  final String title;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          icon,
          width: 26.w,
          height: 26.h,
        ),
        SizedBox(height: 4.h),
        Text(
          title,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: isSelected ? Theme.of(context).colorScheme.primary : const Color(0xFF979798),
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ],
    );
  }
}
