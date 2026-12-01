import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:elevate/core/errors/failure.dart';
import 'package:elevate/home/data/data%20sources/remote-data-source.dart';
import 'package:elevate/home/data/models/product-model.dart';
import 'package:elevate/home/domain/repos/repo.dart';

class RepoImplementation implements Repo {
  final RemoteDataSource remoteDataSource;

  RepoImplementation({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProductModel>>> getProductsData() async {
    try {
      final products = await remoteDataSource.getProductsData();
      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure.FromDioError(e));
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
