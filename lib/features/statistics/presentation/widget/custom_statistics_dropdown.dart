import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';

class CustomStatisticsDropdownContainer extends StatelessWidget {
  final Widget dropdownwidget;
  const CustomStatisticsDropdownContainer({
    super.key,
    required this.dropdownwidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.cF4F6F8, width: 1.w),
      ),
      child: dropdownwidget,
    );
  }
}
