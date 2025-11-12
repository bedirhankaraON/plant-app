import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'package:plant_app/core/core.dart';
import 'package:plant_app/features/dashboard/data/models/models.dart';

@injectable
class DashboardService {
  DashboardService(this._dio);
  final Dio _dio;

  Future<SimpleDataDTO<CategoryDTO>> getCategories() async {
    final response = await _dio.get<String>(
      '/getCategories',
    );

    final responseData = response.data;
    Map<String, dynamic> jsonData;

    if (responseData is String) {
      jsonData = jsonDecode(responseData) as Map<String, dynamic>;
    } else {
      throw Exception('Unexpected response format: ${responseData.runtimeType}');
    }

    return SimpleDataDTO<CategoryDTO>.fromJson(
      jsonData,
      (json) => CategoryDTO.fromJson(json! as Map<String, dynamic>),
    );
  }

  Future<SingleDataDTO<QuestionDTO>> getQuestions() async {
    final response = await _dio.get<String>(
      '/getQuestions',
    );

    final responseData = response.data;
    List<dynamic> jsonData;

    if (responseData is String) {
      jsonData = jsonDecode(responseData) as List<dynamic>;
    } else {
      throw Exception('Unexpected response format: ${responseData.runtimeType}');
    }

    return SingleDataDTO<QuestionDTO>.fromJson(
      jsonData,
      (json) => QuestionDTO.fromJson(json! as Map<String, dynamic>),
    );
  }
}
