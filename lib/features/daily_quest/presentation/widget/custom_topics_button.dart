import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomTopicsButton extends StatelessWidget {
  const CustomTopicsButton({
    super.key,

    required this.title,
    required this.onTapcross,
  });

  final String title;
  final VoidCallback onTapcross;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.primaryColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextFontStyle.txtfontstyle12w500c212B36atkinsonHyperlegible
                .copyWith(color: AppColors.cFFFFFF),
          ),
          UIHelper.horizontalSpace(8.w),
          GestureDetector(
            onTap: onTapcross,
            child: SvgPicture.asset(AppIcons.cross),
          ),
        ],
      ),
    );
  }
}
