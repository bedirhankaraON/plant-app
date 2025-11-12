import 'package:injectable/injectable.dart';
import 'package:plant_app/core/domain/models/data_result.dart';
import 'package:plant_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:plant_app/features/dashboard/domain/entities/category.dart';
import 'package:plant_app/features/dashboard/domain/entities/category_image.dart';
import 'package:plant_app/features/dashboard/domain/entities/question.dart';
import 'package:plant_app/features/dashboard/domain/repositories/dashboard_repository.dart';

@Injectable(as: DashboardRepository)
class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._remoteDataSource);

  final DashboardRemoteDataSource _remoteDataSource;

  @override
  Future<DataResult<List<Category>>> getCategories() async {
    try {
      final result = await _remoteDataSource.getCategories();
      final entities = result.data
          .map(
            (dto) => Category(
              id: dto.id,
              name: dto.name,
              createdAt: dto.createdAt,
              updatedAt: dto.updatedAt,
              publishedAt: dto.publishedAt,
              title: dto.title,
              rank: dto.rank,
              image: CategoryImage(
                id: dto.image.id,
                name: dto.image.name,
                alternativeText: dto.image.alternativeText,
                caption: dto.image.caption,
                width: dto.image.width,
                height: dto.image.height,
                hash: dto.image.hash,
                ext: dto.image.ext,
                mime: dto.image.mime,
                size: dto.image.size,
                url: dto.image.url,
                previewUrl: dto.image.previewUrl,
                provider: dto.image.provider,
                createdAt: dto.image.createdAt,
                updatedAt: dto.image.updatedAt,
              ),
            ),
          )
          .toList();
      return DataResult.success(entities);
    } on Exception catch (error, stackTrace) {
      return DataResult.failure(
        ResponseFailure.fromException(error, stackTrace),
      );
    }
  }

  @override
  Future<DataResult<List<Question>>> getQuestions() async {
    try {
      final result = await _remoteDataSource.getQuestions();
      final entities = result.data
          .map(
            (dto) => Question(
              id: dto.id,
              title: dto.title,
              subtitle: dto.subtitle,
              imageUri: dto.imageUri,
              uri: dto.uri,
              order: dto.order,
            ),
          )
          .toList();
      return DataResult.success(entities);
    } on Exception catch (error, stackTrace) {
      return DataResult.failure(
        ResponseFailure.fromException(error, stackTrace),
      );
    }
  }
}
