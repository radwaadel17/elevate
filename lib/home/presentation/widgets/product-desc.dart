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
      child: Text("Your perfect pack for everyday use and walks in the forest. Stash your laptop (up to 15 inches) in the padded sleeve, your everyday",style: 
      AppTextStyles.textStyle14Regular(context),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,));
  }
}
