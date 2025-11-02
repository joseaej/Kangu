import 'package:flutter/material.dart';
import 'package:kangu/app/theme.dart';
import 'package:sizer/sizer.dart';

Widget principalRectangularButton({
  String buttonText = 'SIGN IN',
  required Function()? onPressed,
  required BuildContext context,
}) {
  return SizedBox(
    width: 80.w,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.primaryAppColor,

        padding: EdgeInsets.symmetric(vertical: 1.h),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.w)),
        elevation: 8,
      ),
      child: Text(
        buttonText,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
  );
}
