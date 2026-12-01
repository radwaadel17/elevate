import 'package:dartz/dartz.dart';
import 'package:elevate/core/errors/failure.dart';
import 'package:elevate/home/data/models/product-model.dart';

abstract class Repo {
  Future<Either<Failure, List<ProductModel>>> getProductsData();

 
}