import 'package:injectable/injectable.dart';

import 'package:plant_app/core/domain/models/data_result.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/repositories/dashboard_repository.dart';

@injectable
class GetCategoriesUseCase {
  GetCategoriesUseCase(this._repository);

  final DashboardRepository _repository;

  Future<DataResult<List<Category>>> call() {
    return _repository.getCategories();
  }
}
