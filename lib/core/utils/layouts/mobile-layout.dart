import 'package:elevate/home/data/models/product-model.dart';
import 'package:elevate/home/presentation/widgets/product-item.dart';
import 'package:flutter/material.dart';

class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProductItem(
        productModel: ProductModel.dummy()
      ),
    );
  }
}