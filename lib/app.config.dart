// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:plant_app/core/services/dio_network_service.dart' as _i364;
import 'package:plant_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart' as _i883;
import 'package:plant_app/features/dashboard/data/repositories/dashboard_repository_impl.dart' as _i595;
import 'package:plant_app/features/dashboard/data/services/dashboard_service.dart' as _i1070;
import 'package:plant_app/features/dashboard/domain/repositories/dashboard_repository.dart' as _i279;
import 'package:plant_app/features/dashboard/domain/usecases/get_categories_usecase.dart' as _i63;
import 'package:plant_app/features/dashboard/domain/usecases/get_questions_usecase.dart' as _i839;
import 'package:plant_app/features/onboarding/presentation/cubit/onboarding_cubit.dart' as _i887;
import 'package:plant_app/features/paywall/presentation/cubit/paywall_cubit.dart' as _i796;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final dioNetworkService = _$DioNetworkService();
    gh.factory<_i887.OnboardingCubit>(() => _i887.OnboardingCubit());
    gh.factory<_i796.PaywallCubit>(() => _i796.PaywallCubit());
    gh.singleton<_i361.Dio>(() => dioNetworkService.dio);
    gh.factory<_i1070.DashboardService>(() => _i1070.DashboardService(gh<_i361.Dio>()));
    gh.factory<_i883.DashboardRemoteDataSource>(
        () => _i883.DashboardRemoteDataSourceImpl(gh<_i1070.DashboardService>()));
    gh.factory<_i279.DashboardRepository>(() => _i595.DashboardRepositoryImpl(gh<_i883.DashboardRemoteDataSource>()));
    gh.factory<_i839.GetQuestionsUseCase>(() => _i839.GetQuestionsUseCase(gh<_i279.DashboardRepository>()));
    gh.factory<_i63.GetCategoriesUseCase>(() => _i63.GetCategoriesUseCase(gh<_i279.DashboardRepository>()));
    return this;
  }
}

class _$DioNetworkService extends _i364.DioNetworkService {}
