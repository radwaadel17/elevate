import 'package:elevate/home/data/models/product-model.dart';

sealed class ProductState {
  const ProductState();
}

final class ProductInitial extends ProductState {
  const ProductInitial();
}

final class ProductLoading extends ProductState {
  const ProductLoading();
}

final class ProductSuccess extends ProductState {
  final List<ProductModel> products;
  const ProductSuccess({required this.products});
}

final class ProductError extends ProductState {
  final String message;
  const ProductError({required this.message});
}