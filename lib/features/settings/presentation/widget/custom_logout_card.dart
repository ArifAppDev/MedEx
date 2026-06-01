import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomLogoutCard extends StatelessWidget {
  const CustomLogoutCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTapLogout,
  });
  final String icon;
  final String title;
  final VoidCallback onTapLogout;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapLogout,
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
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      SvgPicture.asset(icon),
                      UIHelper.horizontalspace12,

                      Text(
                        title,
                        style: TextFontStyle.txtfontstyle16w400cB52323,
                      ),
                    ],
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
