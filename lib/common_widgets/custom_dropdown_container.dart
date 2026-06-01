import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';

class CustomDropdownContainer extends StatelessWidget {
  const CustomDropdownContainer({super.key, required this.dropdownwidget});
  final Widget dropdownwidget;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.cFAFAFA,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.cDFE3E8, width: 1.w),
      ),
      child: dropdownwidget,
    );
  }
}
