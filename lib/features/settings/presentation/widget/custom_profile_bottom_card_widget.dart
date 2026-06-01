import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomProfileBottomCardWidget extends StatelessWidget {
  const CustomProfileBottomCardWidget({
    super.key,
    required this.bottomicon,
    required this.bottomtitle,
    required this.onTap,
  });

  final String bottomicon;

  final String bottomtitle;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cFFFFFF,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12.r),
              bottomRight: Radius.circular(12.r),
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(bottomicon),
                      UIHelper.horizontalspace12,

                      Text(
                        bottomtitle,
                        style: TextFontStyle.txtfontstyle16w400c637381,
                      ),
                    ],
                  ),
                  SvgPicture.asset(
                    AppIcons.arrowright,
                    colorFilter: ColorFilter.mode(
                      AppColors.c637381,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
