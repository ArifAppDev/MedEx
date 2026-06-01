import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomDailyQuestCard extends StatelessWidget {
  const CustomDailyQuestCard({
    super.key,
    required this.question,

    required this.maxpoint,
    required this.eststarttime,
    required this.estendTime,
    required this.onTapLetStartQuest,
  });
  final String question;
  final String eststarttime;
  final String estendTime;
  final String maxpoint;
  final VoidCallback onTapLetStartQuest;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.cFFFFFF,

          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(255, 168, 167, 0.15),
              blurRadius: 25,
              spreadRadius: -1,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 50.h,
              width: 50.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(160.r),
                color: AppColors.cFFEAEA,
              ),
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
              child: Center(child: SvgPicture.asset(AppIcons.quest)),
            ),
            UIHelper.verticalspace12,

            Text(
              'Daily Quest',
              style: TextFontStyle.txtfontstyle18w500c212B36robotoMono,
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              'Sharpen your clinical knowledge',
              style:
                  TextFontStyle.txtfontstyle14w400c637381atkinsonHyperlegible,
            ),

            UIHelper.verticalspace16,
            IntrinsicHeight(
              child: Row(
                spacing: 10.w,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: AppColors.cF9FAFB,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          Container(
                            padding: EdgeInsets.all(8.sp),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(160.r),
                              color: AppColors.cFFEAE,
                            ),
                            child: SvgPicture.asset(AppIcons.question),
                          ),

                          UIHelper.verticalSpace(8.h),
                          Text(
                            textAlign: TextAlign.center,
                            'Questions',
                            style: TextFontStyle.txtfontstyle14w400c4A5565,
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            textAlign: TextAlign.center,
                            question,
                            style: TextFontStyle
                                .txtfontstyle16w500c212B36robotoMono,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: AppColors.cF9FAFB,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          Container(
                            padding: EdgeInsets.all(8.sp),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(160.r),
                              color: AppColors.cFFEAE,
                            ),
                            child: SvgPicture.asset(AppIcons.time),
                          ),

                          UIHelper.verticalSpace(8.h),
                          Text(
                            textAlign: TextAlign.center,
                            'Est. Time',
                            style: TextFontStyle.txtfontstyle14w400c4A5565,
                          ),
                          UIHelper.verticalSpace(4.h),

                          Text(
                            textAlign: TextAlign.center,
                            '$eststarttime-$estendTime min',
                            style: TextFontStyle
                                .txtfontstyle16w500c212B36robotoMono,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: AppColors.cF9FAFB,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          Container(
                            padding: EdgeInsets.all(8.sp),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(160.r),
                              color: AppColors.cFFEAE,
                            ),
                            child: SvgPicture.asset(AppIcons.maxpoint),
                          ),

                          UIHelper.verticalSpace(8.h),
                          Text(
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            'Max Points',
                            style: TextFontStyle.txtfontstyle14w400c4A5565,
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            maxpoint,
                            style: TextFontStyle
                                .txtfontstyle16w500c212B36robotoMono,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalspace32,
            CustomButtonprimary(
              title: 'Let’s Start Quest',
              onTap: onTapLetStartQuest,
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
