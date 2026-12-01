import 'package:elevate/core/utils/text-styles.dart';
import 'package:flutter/material.dart';

class ProductName extends StatelessWidget {
  const ProductName({
    super.key, required this.name,
  });
 final String name ;
  @override
  Widget build(BuildContext context) {
    return Flexible(child: Text(
      
      "Mens Cotton Jacket",style: AppTextStyles.textStyle14Regular(context),
      overflow: TextOverflow.ellipsis,));
  }
}