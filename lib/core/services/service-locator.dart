import 'package:dio/dio.dart';
import 'package:elevate/core/services/api-service.dart';
import 'package:elevate/core/utils/constants.dart';
import 'package:elevate/home/data/data%20sources/remote-data-source.dart';
import 'package:elevate/home/data/repos/repo-implementation.dart';
import 'package:elevate/home/domain/repos/repo.dart';
import 'package:elevate/home/presentation/manager/cubits/product-cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
 
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: baseApiUrl,
        receiveDataWhenStatusError: true,
      ),
    ),
  );

  getIt.registerLazySingleton<ApiServices>(
    () => ApiServices(getIt<Dio>()),
  );

  getIt.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(apiService: getIt<ApiServices>()),
  );

  getIt.registerLazySingleton<Repo>(
    () => RepoImplementation(remoteDataSource: getIt<RemoteDataSource>()),
  );

  getIt.registerFactory<ProductCubit>(
    () => ProductCubit(getIt<Repo>()),
  );
}