import 'package:plant_app/core/data/dtos/simple_data_dto.dart';
import 'package:plant_app/core/data/dtos/single_data_dto.dart';
import 'package:plant_app/features/dashboard/data/models/category_dto.dart';
import 'package:plant_app/features/dashboard/data/models/category_image_dto.dart';
import 'package:plant_app/features/dashboard/data/models/question_dto.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/entities/category_image.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';

class Any {
  Any._();

  static final testDateTime = DateTime(2024);

  static final categoryImage = CategoryImage(
    id: 1,
    name: 'test.jpg',
    url: '',
    createdAt: testDateTime,
    updatedAt: testDateTime,
  );

  static final category = Category(
    id: 1,
    name: 'Test Category',
    createdAt: testDateTime,
    updatedAt: testDateTime,
    publishedAt: testDateTime,
    title: 't',
    rank: 1,
    image: categoryImage,
  );

  static final List<Category> categories = [category];

  static const question = Question(
    id: 1,
    title: 'Test Question',
    subtitle: 'Test Subtitle',
    imageUri: '',
    uri: '',
    order: 1,
  );

  static final List<Question> questions = [question];

  static final categoryImageDTO = CategoryImageDTO(
    id: 1,
    name: 'test_image.jpg',
    url: 'https://example.com/image.jpg',
    createdAt: testDateTime,
    updatedAt: testDateTime,
    alternativeText: 'Test Image',
    caption: 'Test Caption',
    width: 800,
    height: 600,
    hash: 'test_hash',
    ext: '.jpg',
    mime: 'image/jpeg',
    size: 1024.5,
    previewUrl: 'https://example.com/preview.jpg',
    provider: 'local',
  );

  static final categoryDTO = CategoryDTO(
    id: 1,
    name: 'Test Category',
    createdAt: testDateTime,
    updatedAt: testDateTime,
    publishedAt: testDateTime,
    title: 'Test Title',
    rank: 1,
    image: categoryImageDTO,
  );

  static final categoryDTO2 = CategoryDTO(
    id: 2,
    name: 'Test Category 2',
    createdAt: testDateTime,
    updatedAt: testDateTime,
    publishedAt: testDateTime,
    title: 'Test Title 2',
    rank: 2,
    image: categoryImageDTO,
  );

  static final simpleCategoryDTO = CategoryDTO(
    id: 1,
    name: 'Test',
    createdAt: testDateTime,
    updatedAt: testDateTime,
    publishedAt: testDateTime,
    title: 't',
    rank: 1,
    image: CategoryImageDTO(
      id: 1,
      name: 'test.jpg',
      url: 'url',
      createdAt: testDateTime,
      updatedAt: testDateTime,
    ),
  );

  static const questionDTO = QuestionDTO(
    id: 1,
    title: 'Test Question',
    subtitle: 'Test Subtitle',
    imageUri: 'https://example.com/question.jpg',
    uri: 'https://example.com/question',
    order: 1,
  );

  static const questionDTO2 = QuestionDTO(
    id: 2,
    title: 'Test Question 2',
    subtitle: 'Test Subtitle 2',
    imageUri: 'https://example.com/question2.jpg',
    uri: 'https://example.com/question2',
    order: 2,
  );

  static const detailedQuestionDTO = QuestionDTO(
    id: 99,
    title: 'Detailed Question',
    subtitle: 'Detailed Subtitle',
    imageUri: 'https://example.com/detailed.jpg',
    uri: 'https://example.com/detailed',
    order: 5,
  );

  static const simpleQuestionDTO = QuestionDTO(
    id: 1,
    title: 'Q',
    subtitle: 'S',
    imageUri: 'uri',
    uri: 'uri',
    order: 1,
  );

  static const paginationDTO = PaginationDTO(
    page: 1,
    pageSize: 10,
    pageCount: 1,
    total: 1,
  );

  static const emptyPaginationDTO = PaginationDTO(
    page: 1,
    pageSize: 10,
    pageCount: 0,
    total: 0,
  );

  static const multiplePaginationDTO = PaginationDTO(
    page: 1,
    pageSize: 10,
    pageCount: 1,
    total: 2,
  );

  static const metaDTO = MetaDTO(pagination: paginationDTO);
  static const emptyMetaDTO = MetaDTO(pagination: emptyPaginationDTO);
  static const multipleMetaDTO = MetaDTO(pagination: multiplePaginationDTO);

  static final simpleDataDTO = SimpleDataDTO<CategoryDTO>(
    data: [categoryDTO],
    meta: metaDTO,
  );

  static const emptySimpleDataDTO = SimpleDataDTO<CategoryDTO>(
    data: [],
    meta: emptyMetaDTO,
  );

  static final multipleSimpleDataDTO = SimpleDataDTO<CategoryDTO>(
    data: [categoryDTO, categoryDTO2],
    meta: multipleMetaDTO,
  );

  static final simpleCategoriesDTO = SimpleDataDTO<CategoryDTO>(
    data: [simpleCategoryDTO],
    meta: metaDTO,
  );

  static const singleDataDTO = SingleDataDTO<QuestionDTO>(
    data: [questionDTO],
  );

  static const emptySingleDataDTO = SingleDataDTO<QuestionDTO>(
    data: [],
  );

  static const multipleSingleDataDTO = SingleDataDTO<QuestionDTO>(
    data: [questionDTO, questionDTO2],
  );

  static const detailedSingleDataDTO = SingleDataDTO<QuestionDTO>(
    data: [detailedQuestionDTO],
  );

  static const simpleQuestionsDTO = SingleDataDTO<QuestionDTO>(
    data: [simpleQuestionDTO],
  );

  static const errorMessage = 'Test error message';
  static const testError = 'Test error';
}
