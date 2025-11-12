import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'onboarding_state.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState(currentPage: 0));

  void nextPage() {
    if (state.currentPage < 2) {
      emit(state.copyWith(currentPage: state.currentPage + 1));
    }
  }

  void onPageChanged(int index) {
    emit(state.copyWith(currentPage: index));
  }

  void goToPage(int page) {
    if (page >= 0 && page <= 2) {
      emit(state.copyWith(currentPage: page));
    }
  }
}
