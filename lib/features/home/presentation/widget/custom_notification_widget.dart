import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomNotificationWidget extends StatelessWidget {
  const CustomNotificationWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.notificaitonTime,
  });

  final String icon;
  final String title;
  final String subtitle;
  final String notificaitonTime;

  @override
  Widget build(BuildContext context) {
    final bool isPending = title.toLowerCase().contains("pending");

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cFFFFFF,
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                  padding: EdgeInsets.all(8.sp),
                  child: SvgPicture.asset(
                    icon,
                    colorFilter: ColorFilter.mode(
                      AppColors.primaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),

                UIHelper.horizontalSpace(8.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextFontStyle.txtfontstyle14w400c212B36,
                      ),
                      UIHelper.verticalSpace(4.h),
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextFontStyle.txtfontstyle12w400c919EAB,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 12.w),
            child: Text(
              "$notificaitonTime ago",
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isPending ? FontWeight.w400 : FontWeight.w500,
                color: AppColors.c212B36,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
