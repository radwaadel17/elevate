import 'package:elevate/home/data/models/product-model.dart';
import 'package:elevate/home/presentation/widgets/product-item.dart';
import 'package:flutter/material.dart';

class CustomGridView extends StatelessWidget {
  const CustomGridView({
    super.key,  required this.crossAxisCount,
  });
  final int crossAxisCount  ; 
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
      ),
      itemCount: 15,
      itemBuilder: (context, index) {
        return ProductItem(productModel: ProductModel.dummy(),);
      },
    );
  }
}