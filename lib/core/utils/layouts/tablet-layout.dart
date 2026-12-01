import 'package:elevate/home/data/models/product-model.dart';
import 'package:elevate/home/presentation/widgets/product-item.dart';
import 'package:flutter/material.dart';

class TabletLayout extends StatelessWidget {
  const TabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.7,
        ),
        itemCount: 15,
        itemBuilder: (context, index) {
          return ProductItem(productModel: ProductModel.dummy(),);
        },
      )
    );
  }
}