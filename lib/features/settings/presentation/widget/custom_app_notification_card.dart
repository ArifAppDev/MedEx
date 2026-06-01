import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomAppNotificationCard extends StatelessWidget {
  const CustomAppNotificationCard({
    super.key,
    required this.appnotificationSwitch,
  });

  final Widget appnotificationSwitch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(color: AppColors.cFFFFFF),
        padding: EdgeInsets.all(16.sp),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(160.r),
                color: AppColors.cFFF5F5,
              ),
              padding: EdgeInsets.all(12.sp),
              child: SvgPicture.asset(
                AppIcons.appnotifications,
                colorFilter: ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            UIHelper.horizontalspace12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reminder Timing',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextFontStyle.txtfontstyle14w500c454F5BrobotoMono,
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    'Set reminders for your quests',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextFontStyle
                        .txtfontstyle12w400c919EABatkinsonHyperlegible,
                  ),
                ],
              ),
            ),

            appnotificationSwitch,
          ],
        ),
      ),
    );
  }
}
