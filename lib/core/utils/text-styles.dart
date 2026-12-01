import 'package:elevate/core/utils/app-colors.dart';
import 'package:elevate/core/utils/size-config.dart';
import 'package:flutter/material.dart';


abstract class AppTextStyles {
 

  static TextStyle textStyle14Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 14),
      fontWeight: FontWeight.w400,
      color: AppColors.darkText,
    );
  }

  static TextStyle textStyle12Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 12),
      fontWeight: FontWeight.w400,
      color: AppColors.darkText,
    );
  }
   static TextStyle textStyle13Regular(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 13),
      fontWeight: FontWeight.w400,
      color: AppColors.darkText,
    );
  }


  static TextStyle textStyle11RegularLineThrough(BuildContext context) {
    return TextStyle(
      fontSize: getResponsiveFontSize(context, fontSize: 11),
      fontWeight: FontWeight.w400,
      color: AppColors.primary,
      decoration: TextDecoration.lineThrough,
  
    );
  }
}
double getResponsiveFontSize(context, {required double fontSize}) {
  double scaleFactor = getScaleFactor(context);
  double responsiveFontSize = fontSize * scaleFactor;
  double lowerLimit = fontSize * .8;
  double upperLimit = fontSize * 1;
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor(context) {
  SizeConfig.init(context);
  double width = SizeConfig.screenWidth;
  if (width < SizeConfig.tablet) {
    return width / 400;
  } else if (width < SizeConfig.tablet) {
    return width / 800;
  } else {
    return width / 1100;
  }
} 