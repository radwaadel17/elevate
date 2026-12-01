import 'package:elevate/core/utils/app-colors.dart';
import 'package:elevate/core/utils/text-styles.dart';
import 'package:flutter/material.dart';

class Review extends StatelessWidget {
  const Review({
    super.key, required this.review,
  });
  final String review ; 
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Review ($review)",style: AppTextStyles.textStyle13Regular(context),),
        SizedBox(width: 5,) ,
        Icon(Icons.star,color: AppColors.star,size: 24,),
      ],
    );
  }
}