import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/domain/models/data_result.dart';
import 'package:plant_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:plant_app/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';

import '../../../../dummy/any.dart';

class MockDashboardRemoteDataSource extends Mock implements DashboardRemoteDataSource {}

void main() {
  group('DashboardRepositoryImpl', () {
    late DashboardRemoteDataSource mockRemoteDataSource;
    late DashboardRepositoryImpl repository;

    setUp(() {
      mockRemoteDataSource = MockDashboardRemoteDataSource();
      repository = DashboardRepositoryImpl(mockRemoteDataSource);
    });

    group('getCategories', () {
      test('should return success with list of categories when remote call is successful', () async {
        when(() => mockRemoteDataSource.getCategories()).thenAnswer((_) async => Any.simpleDataDTO);

        final result = await repository.getCategories();

        expect(result.isSuccess, isTrue);
        expect(result.dataOrNull, isA<List<Category>>());
        expect(result.dataOrNull?.length, equals(1));

        final category = result.dataOrNull!.first;
        expect(category.id, equals(1));
        expect(category.name, equals('Test Category'));
        expect(category.title, equals('Test Title'));
        expect(category.rank, equals(1));
        expect(category.createdAt, equals(Any.testDateTime));
        expect(category.updatedAt, equals(Any.testDateTime));
        expect(category.publishedAt, equals(Any.testDateTime));
        expect(category.image.id, equals(1));
        expect(category.image.name, equals('test_image.jpg'));
        expect(category.image.url, equals('https://example.com/image.jpg'));

        verify(() => mockRemoteDataSource.getCategories()).called(1);
      });

      test('should correctly map all category image properties', () async {
        when(() => mockRemoteDataSource.getCategories()).thenAnswer((_) async => Any.simpleDataDTO);

        final result = await repository.getCategories();

        final categoryImage = result.dataOrNull!.first.image;
        expect(categoryImage.id, equals(1));
        expect(categoryImage.name, equals('test_image.jpg'));
        expect(categoryImage.alternativeText, equals('Test Image'));
        expect(categoryImage.caption, equals('Test Caption'));
        expect(categoryImage.width, equals(800));
        expect(categoryImage.height, equals(600));
        expect(categoryImage.hash, equals('test_hash'));
        expect(categoryImage.ext, equals('.jpg'));
        expect(categoryImage.mime, equals('image/jpeg'));
        expect(categoryImage.size, equals(1024.5));
        expect(categoryImage.url, equals('https://example.com/image.jpg'));
        expect(categoryImage.previewUrl, equals('https://example.com/preview.jpg'));
        expect(categoryImage.provider, equals('local'));
        expect(categoryImage.createdAt, equals(Any.testDateTime));
        expect(categoryImage.updatedAt, equals(Any.testDateTime));
      });

      test('should return success with empty list when no categories', () async {
        when(() => mockRemoteDataSource.getCategories()).thenAnswer((_) async => Any.emptySimpleDataDTO);

        final result = await repository.getCategories();

        expect(result.isSuccess, isTrue);
        expect(result.dataOrNull, isA<List<Category>>());
        expect(result.dataOrNull?.length, equals(0));
        verify(() => mockRemoteDataSource.getCategories()).called(1);
      });

      test('should return success with multiple categories', () async {
        when(() => mockRemoteDataSource.getCategories()).thenAnswer((_) async => Any.multipleSimpleDataDTO);

        final result = await repository.getCategories();

        expect(result.isSuccess, isTrue);
        expect(result.dataOrNull?.length, equals(2));
        expect(result.dataOrNull?[0].id, equals(1));
        expect(result.dataOrNull?[1].id, equals(2));
        verify(() => mockRemoteDataSource.getCategories()).called(1);
      });

      test('should return failure when remote data source throws an exception', () async {
        final exception = Exception('Network error');
        when(() => mockRemoteDataSource.getCategories()).thenThrow(exception);

        final result = await repository.getCategories();

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<ResponseFailure>());
        expect(result.failureOrNull?.errorMessage, equals('Exception: Network error'));
        expect(result.failureOrNull?.error, equals(exception));
        expect(result.failureOrNull?.stackTrace, isNotNull);
        verify(() => mockRemoteDataSource.getCategories()).called(1);
      });

      test('should return failure with stack trace when exception is thrown', () async {
        final exception = Exception('Test error');
        when(() => mockRemoteDataSource.getCategories()).thenThrow(exception);

        final result = await repository.getCategories();

        expect(result.isFailure, isTrue);
        final failure = result.failureOrNull!;
        expect(failure.error, equals(exception));
        expect(failure.stackTrace, isNotNull);
        expect(failure.errorMessage, contains('Test error'));
      });

      test('should handle different types of exceptions', () async {
        const formatException = FormatException('Invalid format');
        when(() => mockRemoteDataSource.getCategories()).thenThrow(formatException);

        final result = await repository.getCategories();

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull?.error, equals(formatException));
        expect(result.failureOrNull?.errorMessage, contains('Invalid format'));
      });
    });

    group('getQuestions', () {
      test('should return success with list of questions when remote call is successful', () async {
        when(() => mockRemoteDataSource.getQuestions()).thenAnswer((_) async => Any.singleDataDTO);

        final result = await repository.getQuestions();

        expect(result.isSuccess, isTrue);
        expect(result.dataOrNull, isA<List<Question>>());
        expect(result.dataOrNull?.length, equals(1));

        final question = result.dataOrNull!.first;
        expect(question.id, equals(1));
        expect(question.title, equals('Test Question'));
        expect(question.subtitle, equals('Test Subtitle'));
        expect(question.imageUri, equals('https://example.com/question.jpg'));
        expect(question.uri, equals('https://example.com/question'));
        expect(question.order, equals(1));

        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });

      test('should return success with empty list when no questions', () async {
        when(() => mockRemoteDataSource.getQuestions()).thenAnswer((_) async => Any.emptySingleDataDTO);

        final result = await repository.getQuestions();

        expect(result.isSuccess, isTrue);
        expect(result.dataOrNull, isA<List<Question>>());
        expect(result.dataOrNull?.length, equals(0));
        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });

      test('should return success with multiple questions', () async {
        when(() => mockRemoteDataSource.getQuestions()).thenAnswer((_) async => Any.multipleSingleDataDTO);

        final result = await repository.getQuestions();

        expect(result.isSuccess, isTrue);
        expect(result.dataOrNull?.length, equals(2));
        expect(result.dataOrNull?[0].id, equals(1));
        expect(result.dataOrNull?[0].title, equals('Test Question'));
        expect(result.dataOrNull?[1].id, equals(2));
        expect(result.dataOrNull?[1].title, equals('Test Question 2'));
        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });

      test('should correctly map all question properties', () async {
        when(() => mockRemoteDataSource.getQuestions()).thenAnswer((_) async => Any.detailedSingleDataDTO);

        final result = await repository.getQuestions();

        final question = result.dataOrNull!.first;
        expect(question.id, equals(99));
        expect(question.title, equals('Detailed Question'));
        expect(question.subtitle, equals('Detailed Subtitle'));
        expect(question.imageUri, equals('https://example.com/detailed.jpg'));
        expect(question.uri, equals('https://example.com/detailed'));
        expect(question.order, equals(5));
      });

      test('should return failure when remote data source throws an exception', () async {
        final exception = Exception('Network error');
        when(() => mockRemoteDataSource.getQuestions()).thenThrow(exception);

        final result = await repository.getQuestions();

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<ResponseFailure>());
        expect(result.failureOrNull?.errorMessage, equals('Exception: Network error'));
        expect(result.failureOrNull?.error, equals(exception));
        expect(result.failureOrNull?.stackTrace, isNotNull);
        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });

      test('should return failure with stack trace when exception is thrown', () async {
        final exception = Exception('Test error');
        when(() => mockRemoteDataSource.getQuestions()).thenThrow(exception);

        final result = await repository.getQuestions();

        expect(result.isFailure, isTrue);
        final failure = result.failureOrNull!;
        expect(failure.error, equals(exception));
        expect(failure.stackTrace, isNotNull);
        expect(failure.errorMessage, contains('Test error'));
      });

      test('should handle different types of exceptions', () async {
        final timeoutException = Exception('Timeout');
        when(() => mockRemoteDataSource.getQuestions()).thenThrow(timeoutException);

        final result = await repository.getQuestions();

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull?.error, equals(timeoutException));
        expect(result.failureOrNull?.errorMessage, contains('Timeout'));
      });
    });

    group('integration tests', () {
      test('should handle sequential calls to getCategories and getQuestions', () async {
        when(() => mockRemoteDataSource.getCategories()).thenAnswer((_) async => Any.simpleCategoriesDTO);
        when(() => mockRemoteDataSource.getQuestions()).thenAnswer((_) async => Any.simpleQuestionsDTO);

        final categoriesResult = await repository.getCategories();
        final questionsResult = await repository.getQuestions();

        expect(categoriesResult.isSuccess, isTrue);
        expect(questionsResult.isSuccess, isTrue);
        verify(() => mockRemoteDataSource.getCategories()).called(1);
        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });

      test('should handle one success and one failure', () async {
        when(() => mockRemoteDataSource.getCategories()).thenAnswer((_) async => Any.simpleCategoriesDTO);
        when(() => mockRemoteDataSource.getQuestions()).thenThrow(Exception('Network error'));

        final categoriesResult = await repository.getCategories();
        final questionsResult = await repository.getQuestions();

        expect(categoriesResult.isSuccess, isTrue);
        expect(questionsResult.isFailure, isTrue);
      });
    });
  });
}
