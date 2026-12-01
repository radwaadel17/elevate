import 'package:elevate/home/data/models/product-model.dart';
import 'package:elevate/home/presentation/manager/cubits/product-cubit-states.dart';
import 'package:elevate/home/presentation/manager/cubits/product-cubit.dart';
import 'package:elevate/home/presentation/widgets/product-item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomGridView extends StatelessWidget {
  const CustomGridView({super.key, required this.crossAxisCount});
  final int crossAxisCount;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {if (state is ProductError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<ProductCubit>().getProducts(),
                  child: const Text('Try Again'),
                ),
              ],
            ),
          );
        }
        final isLoading = state is ProductLoading || state is ProductInitial;
        final products = state is ProductSuccess
            ? state.products
            : List.generate(6, (_) => ProductModel.dummy());
        return Skeletonizer(
          enabled: isLoading,
          child: GridView.builder(
            gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: 0.7,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductItem(productModel: products[index]);
            },
          ),
        );
      },
    );
  }
}
