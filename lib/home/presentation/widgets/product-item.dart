import 'package:elevate/core/utils/app-colors.dart';
import 'package:elevate/core/utils/assets.dart';
import 'package:elevate/home/data/models/product-model.dart';
import 'package:elevate/home/presentation/widgets/add-container.dart';
import 'package:elevate/home/presentation/widgets/add-fav.dart';
import 'package:elevate/home/presentation/widgets/prodcut-reviews.dart';
import 'package:elevate/home/presentation/widgets/product-desc.dart';
import 'package:elevate/home/presentation/widgets/product-name.dart';
import 'package:elevate/home/presentation/widgets/product-prices.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({required this.productModel, super.key});
  final ProductModel productModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.white,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: Image.asset(
                    Assets.assetsImagesTest,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductName(name: productModel.title),
                        ProductDescription(
                          description: productModel.description,
                        ),
                        SizedBox(height: 5),
                        Prices(
                          oldPrice: productModel.price,
                          newPrice: productModel.price * 0.8,
                        ),
                        SizedBox(height: 5),
                        Review(review: productModel.rating.rate.toString()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(top: 10, right: 10, child: AddFavWidget()),
            Positioned(bottom: 10, right: 10, child: AddWidget()),
          ],
        ),
      ),
    );
  }
}
