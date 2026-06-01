import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class AlternativeCredentialInfo extends StatelessWidget {
  final String iconPath;
  final String text;
  final void Function()? onTap;
  const AlternativeCredentialInfo({
    super.key,
    required this.iconPath,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.c000000,
          border: Border.all(color: AppColors.cFFFFFF),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(iconPath),
            UIHelper.horizontalSpace(6.w),
            Text(
              text,
              style: TextFontStyle.txtfontstyle26w600cFFFFF.copyWith(
                color: AppColors.cFFFFFF,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
