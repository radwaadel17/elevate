import 'package:elevate/core/services/api-service.dart';
import 'package:elevate/core/utils/constants.dart';
import 'package:elevate/home/data/models/product-model.dart';

abstract class RemoteDataSource {
  
  Future<List<ProductModel>> getProductsData();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final ApiServices apiService;
  RemoteDataSourceImpl({required this.apiService});
  @override
  Future<List<ProductModel>> getProductsData() async {
    var response = await apiService.getData(endPoint: '$baseApiUrl$productsEndPoint');
    List<dynamic> responseData = response.data;
    List<ProductModel> products = [];
    for (var product in responseData) {
      products.add(ProductModel.fromJson(product));
    }
    return products;
  }
}