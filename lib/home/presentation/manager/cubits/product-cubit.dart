import 'package:elevate/home/domain/repos/repo.dart';
import 'package:elevate/home/presentation/manager/cubits/product-cubit-states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class ProductCubit extends Cubit<ProductState> {
  final Repo repo;
  ProductCubit(this.repo) : super(const ProductInitial());
  Future<void> getProducts() async {
    emit(const ProductLoading());
    final result = await repo.getProductsData();
    if (isClosed) return;
    result.fold(
      (failure) => emit(ProductError(message: failure.errorMessage)),
      (products) => emit(ProductSuccess(products: products)),
    );
  }
}