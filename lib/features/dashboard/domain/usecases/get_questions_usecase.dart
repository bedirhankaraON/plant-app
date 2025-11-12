import 'package:injectable/injectable.dart';

import 'package:plant_app/core/domain/models/data_result.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';
import 'package:plant_app/features/dashboard/domain/repositories/dashboard_repository.dart';

@injectable
class GetQuestionsUseCase {
  GetQuestionsUseCase(this._repository);

  final DashboardRepository _repository;

  Future<DataResult<List<Question>>> call() {
    return _repository.getQuestions();
  }
}
