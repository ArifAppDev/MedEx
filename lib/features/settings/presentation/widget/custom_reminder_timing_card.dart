import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomReminderTimingCard extends StatelessWidget {
  const CustomReminderTimingCard({
    super.key,
    required this.firstradioButton,
    required this.secondRadioButton,
    required this.thirdRadioButton,
    required this.onTapFirstRadiobutton,
    required this.onTapSecondRadiobutton,
    required this.onTapThirdRadiobutton,
  });
  final String firstradioButton;
  final String secondRadioButton;
  final String thirdRadioButton;
  final VoidCallback onTapFirstRadiobutton;
  final VoidCallback onTapSecondRadiobutton;
  final VoidCallback onTapThirdRadiobutton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(),
          color: AppColors.cFFFFFF,
        ),
        padding: EdgeInsets.all(16.sp),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(160.r),
                    color: AppColors.cFFF5F5,
                  ),
                  padding: EdgeInsets.all(12.sp),
                  child: Center(
                    child: SvgPicture.asset(
                      AppIcons.appnotifications,
                      colorFilter: ColorFilter.mode(
                        AppColors.primaryColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),

                UIHelper.horizontalspace12,
                Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  'Reminder Timing',
                  style: TextFontStyle.txtfontstyle14w500c454F5BrobotoMono,
                ),
              ],
            ),

            UIHelper.verticalspace12,

            Row(
              children: [
                GestureDetector(
                  onTap: onTapFirstRadiobutton,
                  child: SvgPicture.asset(
                    firstradioButton,
                    height: 20.h,
                    width: 20.w,
                  ),
                ),
                UIHelper.horizontalSpace(8.w),
                Flexible(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    'Morning',
                    style: TextFontStyle
                        .txtfontstyle12w400c919EABatkinsonHyperlegible,
                  ),
                ),

                UIHelper.horizontalSpace(22.w),

                GestureDetector(
                  onTap: onTapSecondRadiobutton,
                  child: SvgPicture.asset(
                    secondRadioButton,
                    height: 20.h,
                    width: 20.w,
                  ),
                ),
                UIHelper.horizontalSpace(8.w),
                Flexible(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    'Afternoon',
                    style: TextFontStyle
                        .txtfontstyle12w400c919EABatkinsonHyperlegible,
                  ),
                ),
                UIHelper.horizontalSpace(22.w),

                GestureDetector(
                  onDoubleTap: onTapThirdRadiobutton,
                  child: SvgPicture.asset(
                    thirdRadioButton,
                    height: 20.h,
                    width: 20.w,
                  ),
                ),
                UIHelper.horizontalSpace(8.w),
                Flexible(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    'Evening',
                    style: TextFontStyle
                        .txtfontstyle12w400c919EABatkinsonHyperlegible,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
