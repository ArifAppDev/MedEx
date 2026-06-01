import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/constants/text_font_style.dart';

class CustomSelectUnselectContainer extends StatelessWidget {
  const CustomSelectUnselectContainer({
    super.key,
    required this.onTap,
    required this.title,
    required this.selectunselectIcon,
    required this.borderColor,
    required this.containerColor,
    this.iconColor,
  });

  final VoidCallback onTap;
  final String selectunselectIcon;
  final String title;
  final Color borderColor;
  final Color containerColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: borderColor, width: 1.w),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              selectunselectIcon,
              height: 20.h,
              width: 20.w,
              colorFilter: iconColor != null
                  ? ColorFilter.mode(iconColor!, BlendMode.srcIn)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextFontStyle.txtfontstyle14w400c3D3B51,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
