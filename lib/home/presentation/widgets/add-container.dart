import 'package:elevate/core/utils/app-colors.dart';
import 'package:flutter/material.dart';

class AddWidget extends StatelessWidget {
  const AddWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.add,
        color: AppColors.white,
        size: 20,
      ),
    );
  }
}