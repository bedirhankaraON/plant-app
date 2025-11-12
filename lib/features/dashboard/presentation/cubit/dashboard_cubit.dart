import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_app/app.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';
import 'package:plant_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:plant_app/features/dashboard/domain/usecases/get_categories_usecase.dart';
import 'package:plant_app/features/dashboard/domain/usecases/get_questions_usecase.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit({
    GetCategoriesUseCase? getCategoriesUseCase,
    GetQuestionsUseCase? getQuestionsUseCase,
  }) : _getCategoriesUseCase = getCategoriesUseCase ?? GetCategoriesUseCase(getIt<DashboardRepository>()),
       _getQuestionsUseCase = getQuestionsUseCase ?? GetQuestionsUseCase(getIt<DashboardRepository>()),
       super(const DashboardState());

  final GetCategoriesUseCase _getCategoriesUseCase;
  final GetQuestionsUseCase _getQuestionsUseCase;

  Future<void> loadDashboard() async {
    emit(state.copyWith(status: DashboardStatus.loading));

    final categoriesResult = await _getCategoriesUseCase();
    final questionsResult = await _getQuestionsUseCase();

    categoriesResult.fold(
      onSuccess: (categories) {
        questionsResult.fold(
          onSuccess: (questions) {
            emit(
              state.copyWith(
                status: DashboardStatus.success,
                categories: categories,
                questions: questions,
              ),
            );
          },
          onFailure: (failure) {
            emit(
              state.copyWith(
                status: DashboardStatus.error,
                error: failure.errorMessage,
              ),
            );
          },
        );
      },
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: DashboardStatus.error,
            error: failure.errorMessage,
          ),
        );
      },
    );
  }
}
