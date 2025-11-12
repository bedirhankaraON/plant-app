part of 'dashboard_cubit.dart';

class DashboardState extends Equatable {
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.categories = const [],
    this.questions = const [],
    this.error,
  });

  final DashboardStatus status;
  final List<Category> categories;
  final List<Question> questions;
  final String? error;

  DashboardState copyWith({
    DashboardStatus? status,
    List<Category>? categories,
    List<Question>? questions,
    String? error,
  }) {
    return DashboardState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      questions: questions ?? this.questions,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    status,
    categories,
    questions,
    error,
  ];
}

enum DashboardStatus {
  initial,
  loading,
  success,
  error,
}
