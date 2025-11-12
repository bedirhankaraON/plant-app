import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioNetworkService {
  @singleton
  Dio get dio => Dio(
        BaseOptions(
          baseUrl: 'https://dummy-api-jtg6bessta-ey.a.run.app',
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );
}
