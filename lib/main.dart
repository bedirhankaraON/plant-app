import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plant_app/app.dart';
import 'package:plant_app/core/routing/app_router.dart';
import 'package:plant_app/theme/app_theme.dart';
import 'package:plant_app/theme/theme_mode_provider.dart';

final appRouter = AppRouter();

void main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await ScreenUtil.ensureScreenSize();
      await EasyLocalization.ensureInitialized();
      configureDependencies();

      runApp(
        EasyLocalization(
          supportedLocales: const [Locale('en')],
          path: 'assets/translations',
          fallbackLocale: const Locale('en'),
          child: const MainApp(),
        ),
      );
    },
    (error, stackTrace) {
      debugPrint('Error: $error');
      debugPrint('Stack Trace: $stackTrace');
    },
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      builder: (context, child) => ValueListenableBuilder<ThemeMode>(
        valueListenable: ThemeModeProvider.themeMode,
        builder: (context, themeMode, _) {
          return MaterialApp.router(
            title: 'Plant App',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            routerConfig: appRouter.config(),
          );
        },
      ),
    );
  }
}
