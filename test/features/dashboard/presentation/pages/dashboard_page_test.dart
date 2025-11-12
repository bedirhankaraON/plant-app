import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';
import 'package:plant_app/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:plant_app/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/dashboard_success_view.dart';

import '../../../../dummy/any.dart';
import '../../../../flutter_test_config.dart';

class MockDashboardCubit extends Mock implements DashboardCubit {}

void main() {
  group(DashboardPage, () {
    late DashboardCubit mockDashboardCubit;

    setUp(() async {
      mockDashboardCubit = MockDashboardCubit();

      await GetIt.I.reset();
    });

    testWidgets('should render DashboardScreen', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(const DashboardState());
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.byType(DashboardScreen), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('should render CustomBottomNavBar', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(const DashboardState());
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.byType(CustomBottomNavBar), findsOneWidget);
    });

    testWidgets('should show CircularProgressIndicator when status is initial', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(const DashboardState());
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(Center), findsWidgets);
    });

    testWidgets('should show CircularProgressIndicator when status is loading', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(const DashboardState(status: DashboardStatus.loading));
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(Center), findsWidgets);
    });

    testWidgets('should show DashboardSuccessView when status is success', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(
        DashboardState(
          status: DashboardStatus.success,
          categories: Any.categories,
          questions: Any.questions,
        ),
      );
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.byType(DashboardSuccessView), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('should show error message when status is error', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(
        const DashboardState(
          status: DashboardStatus.error,
          error: Any.errorMessage,
        ),
      );
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.text('Error: ${Any.errorMessage}'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byType(DashboardSuccessView), findsNothing);
    });

    testWidgets('should show default error message when status is error and error is null', (tester) async {
      when(() => mockDashboardCubit.state).thenReturn(
        const DashboardState(
          status: DashboardStatus.error,
        ),
      );
      when(() => mockDashboardCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());

      await tester.pumpAppWithCubit(const DashboardScreen(), cubit: mockDashboardCubit);

      expect(find.text('Error: Unknown error'), findsOneWidget);
    });

    group('golden tests', () {
      DashboardCubit createTestCubit({
        DashboardStatus? status,
        List<Category>? categories,
        List<Question>? questions,
        String? error,
      }) {
        final testCubit = MockDashboardCubit();
        when(() => testCubit.state).thenReturn(
          DashboardState(
            status: status ?? DashboardStatus.success,
            categories: categories ?? [],
            questions: questions ?? [],
            error: error,
          ),
        );
        when(() => testCubit.stream).thenAnswer((_) => const Stream<DashboardState>.empty());
        return testCubit;
      }

      // Removed network images from the golden tests, didn't add the mock images fyi
      testGoldens('should have the correct golden test - All States', (tester) async {
        await tester.pumpWidgetBuilder(
          const DashboardScreen(),
          wrapper: (child) => createTestWidgetWrapper<DashboardCubit>(
            child: child,
            cubit: createTestCubit(
              status: DashboardStatus.success,
              categories: Any.categories,
              questions: Any.questions,
            ),
          ),
          surfaceSize: const Size(360, 800),
        );
        await screenMatchesGolden(tester, 'dashboard_page_success_state');

        await tester.pumpWidgetBuilder(
          const DashboardScreen(),
          wrapper: (child) => createTestWidgetWrapper<DashboardCubit>(
            child: child,
            cubit: createTestCubit(
              status: DashboardStatus.error,
              error: Any.errorMessage,
            ),
          ),
          surfaceSize: const Size(360, 800),
        );
        await screenMatchesGolden(tester, 'dashboard_page_error_state');

        await tester.pumpWidgetBuilder(
          const DashboardScreen(),
          wrapper: (child) => createTestWidgetWrapper<DashboardCubit>(
            child: child,
            cubit: createTestCubit(
              status: DashboardStatus.error,
            ),
          ),
          surfaceSize: const Size(360, 800),
        );
        await screenMatchesGolden(tester, 'dashboard_page_error_state_unknown');
      });
    });
  });
}
