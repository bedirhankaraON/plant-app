import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/src/localization.dart';
import 'package:easy_localization/src/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:plant_app/theme/app_theme.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  await GoldenToolkit.runWithConfiguration(
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      await initializeTestConfig();
      await loadAppFonts();
      await ScreenUtil.ensureScreenSize();
      await EasyLocalization.ensureInitialized();
      return testMain();
    },
    config: GoldenToolkitConfiguration(
      skipGoldenAssertion: () => !Platform.isMacOS,
      enableRealShadows: true,
    ),
  );
}

Widget createTestWidgetWrapper<T extends Cubit<Object?>>({
  required Widget child,
  required T cubit,
}) {
  return ScreenUtilInit(
    designSize: const Size(360, 800),
    minTextAdapt: true,
    builder: (context, _) => EasyLocalization(
      supportedLocales: const [Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: BlocProvider<T>.value(
          value: cubit,
          child: child,
        ),
      ),
    ),
  );
}

extension WidgetTesterExtension on WidgetTester {
  Future<void> pumpAppWithCubit<T extends Cubit<Object?>>(
    Widget widget, {
    required T cubit,
  }) async {
    await binding.setSurfaceSize(const Size(360, 800));
    await pumpWidget(createTestWidgetWrapper<T>(child: widget, cubit: cubit));
  }
}

Future<void> initializeTestConfig() async {
  final content = await File('assets/translations/en.json').readAsString();
  final data = jsonDecode(content) as Map<String, dynamic>;
  Localization.load(
    const Locale('en'),
    translations: Translations(data),
  );

  const channel = MethodChannel('plugins.flutter.io/shared_preferences');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
    MethodCall methodCall,
  ) async {
    if (methodCall.method == 'getAll') {
      return <String, dynamic>{};
    }
    return null;
  });
}
