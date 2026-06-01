import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomQuestCard extends StatelessWidget {
  const CustomQuestCard({
    super.key,
    required this.title,
    required this.questCompletedText,
    required this.questAllquestion,
    required this.hourText,
    required this.minuteText,
    required this.onTapStartTodayQuest,
  });
  final String title;
  final String questCompletedText;
  final String questAllquestion;
  final String hourText;
  final String minuteText;
  final VoidCallback onTapStartTodayQuest;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.all(20.sp),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.cFFFFFF,
          boxShadow: [
            BoxShadow(
              color: AppColors.cFFA8A72615Percent,
              blurRadius: 20,
              spreadRadius: -1,
              offset: const Offset(0, 0),
              blurStyle: BlurStyle.outer,
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                SvgPicture.asset(AppIcons.electric),

                SizedBox(width: 6.w),

                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextFontStyle.txtfontstyle18w700c454F5B,
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$questCompletedText/$questAllquestion Completed',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextFontStyle.txtfontstyle14w400c637381urbanist,
                ),
                Container(
                  width: 4.w,
                  height: 4.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.cD9D9D9,
                  ),
                ),
                Text(
                  '${hourText}h${minuteText}m remaining',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: TextFontStyle.txtfontstyle14w400c637381urbanist,
                ),
              ],
            ),
            UIHelper.verticalspace24,
            CustomButtonprimary(
              title: 'Start Todays Quest',
              onTap: onTapStartTodayQuest,
              buttonColor: AppColors.primaryColor,
              textColor: AppColors.cF9FAFB,
              svgicon: AppIcons.arrowrightbig,
            ),
          ],
        ),
      ),
    );
  }
}
