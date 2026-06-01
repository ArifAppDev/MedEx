import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class CustomtitlesubtitleCard extends StatelessWidget {
  const CustomtitlesubtitleCard({
    super.key,
    required this.cardColor,
    required this.title,
    required this.subtitle,
    required this.svgicon,
  });
  final Color cardColor;
  final String title;
  final String subtitle;
  final String svgicon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.c000000,
              borderRadius: BorderRadius.circular(120.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                svgicon,
                colorFilter: ColorFilter.mode(
                  AppColors.c000000,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          UIHelper.horizontalspace12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextFontStyle.txtfontstyle26w600cFFFFF.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                Text(
                  subtitle,
                  style: TextFontStyle.txtfontstyle26w600cFFFFF.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
