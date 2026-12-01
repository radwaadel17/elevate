import 'package:elevate/core/utils/app-colors.dart';
import 'package:flutter/material.dart';

class AddFavWidget extends StatelessWidget {
  const AddFavWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
          height: 30,
          width: 30,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
    
          ),
          child: Icon(
            Icons.favorite_border_sharp,
            color: AppColors.darkText,
            size: 20,
          ),
    );
  }
}

