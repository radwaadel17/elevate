import 'package:elevate/core/utils/text-styles.dart';
import 'package:flutter/material.dart';

class ProductDescription extends StatelessWidget {
  const ProductDescription({
    super.key, required this.description,
  });
  final String description ; 
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Text(description,style: 
      AppTextStyles.textStyle14Regular(context),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,));
  }
}
