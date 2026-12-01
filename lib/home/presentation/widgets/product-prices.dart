import 'package:elevate/core/utils/text-styles.dart';
import 'package:flutter/material.dart';

class Prices extends StatelessWidget {
  const Prices({
    super.key, required this.oldPrice, required this.newPrice,
  });
  final double oldPrice ; 
  final double newPrice ;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Text("\$${newPrice.toStringAsFixed(2)} EGP",style: AppTextStyles.textStyle14Regular(context),),
          SizedBox(width: 5,),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text("\$${oldPrice.toStringAsFixed(2)} EGP",style: AppTextStyles.textStyle11RegularLineThrough(context),)),
          ),
        ],
      ),
    );
  }
}