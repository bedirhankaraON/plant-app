import 'package:plant_app/core/domain/models/data_result.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';

abstract class DashboardRepository {
  Future<DataResult<List<Category>>> getCategories();
  Future<DataResult<List<Question>>> getQuestions();
}
