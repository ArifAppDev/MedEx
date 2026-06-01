import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';


class CustomChooseProgramContainer extends StatelessWidget {
  const CustomChooseProgramContainer({
    super.key,
    required this.title,
    required this.onTap,
  });
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.cFFFFFF,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.cDFE3E8, width: 1.w),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextFontStyle.txtfontstyle16w400c4A55655inter,
              ),
            ),
            Icon(Icons.keyboard_arrow_down, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
