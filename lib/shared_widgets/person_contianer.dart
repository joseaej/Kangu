import 'package:flutter/material.dart';
import 'package:kangu/app/theme.dart';
import 'package:sizer/sizer.dart';

class PersonContainer extends StatelessWidget {
  const PersonContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 20.w,
          height: 20.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 5, color: AppTheme.primaryAppColor),
          ),
        ),
        Container(
          width: 80.w,
          height: 5.h,
          decoration: BoxDecoration(
            color: AppTheme.primaryAppColor,
            border: Border.all(width: 2.0, color: AppTheme.primaryAppColor),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ],
    );
  }
}
/*



*/ 