import 'package:injectable/injectable.dart';
import 'package:plant_app/core/data/dtos/simple_data_dto.dart';
import 'package:plant_app/core/data/dtos/single_data_dto.dart';
import 'package:plant_app/features/dashboard/data/models/category_dto.dart';
import 'package:plant_app/features/dashboard/data/models/question_dto.dart';
import 'package:plant_app/features/dashboard/data/services/dashboard_service.dart';

abstract class DashboardRemoteDataSource {
  Future<SimpleDataDTO<CategoryDTO>> getCategories();
  Future<SingleDataDTO<QuestionDTO>> getQuestions();
}

@Injectable(as: DashboardRemoteDataSource)
class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  DashboardRemoteDataSourceImpl(this._service);

  final DashboardService _service;

  @override
  Future<SimpleDataDTO<CategoryDTO>> getCategories() {
    return _service.getCategories();
  }

  @override
  Future<SingleDataDTO<QuestionDTO>> getQuestions() {
    return _service.getQuestions();
  }
}
