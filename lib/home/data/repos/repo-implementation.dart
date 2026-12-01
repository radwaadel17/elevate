/* class RepoImplementation implements Repo {
  final RemoteDataSource remoteDataSource;

  RepoImplementation({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProductModel>>> getProductsData() async {
    try {
      final products = await remoteDataSource.getProductsData();
      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }
} */