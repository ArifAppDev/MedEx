import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class RecentPerfomenceCard extends StatelessWidget {
  const RecentPerfomenceCard({
    super.key,
    required this.progressday1,
    required this.progressday2,
    required this.progressday3,
    required this.correctionqes1,
    required this.correctionqes2,
    required this.correctionqes3,
    required this.progressbar1,
    required this.progressbar2,
    required this.progressbar3,
    required this.totalquesnumber1,
    required this.totalqesnumber2,
    required this.totalqesnumber3,
  });
  final String progressday1;
  final String progressday2;
  final String progressday3;
  final String correctionqes1;
  final String correctionqes2;
  final String correctionqes3;
  final String totalquesnumber1;
  final String totalqesnumber2;
  final String totalqesnumber3;
  final Widget progressbar1;
  final Widget progressbar2;
  final Widget progressbar3;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: 16.w,
        left: 16.w,
        top: 20.h,
        bottom: 30.h,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.cFFFFFF,
          boxShadow: [
            BoxShadow(
              color: AppColors.cFFA8A72615Percent,
              blurRadius: 24,
              spreadRadius: -1,
              offset: const Offset(0, 0),
              blurStyle: BlurStyle.outer,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(AppIcons.arrowclimp),
                UIHelper.horizontalSpace(8.w),
                Text(
                  'Recent Performance',
                  style: TextFontStyle.txtfontstyle18w600c454F5B,
                ),
              ],
            ),
            UIHelper.verticalspace16,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  progressday1,
                  style: TextFontStyle.txtfontstyle14w600c637381,
                ),
                Text(
                  '$correctionqes1/$totalquesnumber1',
                  style: TextFontStyle.txtfontstyle14w600c637381,
                ),
              ],
            ),
            UIHelper.verticalSpace(8.h),

            progressbar1,
            UIHelper.verticalspace16,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  progressday2,
                  style: TextFontStyle.txtfontstyle14w600c637381,
                ),
                Text(
                  '$correctionqes2/$totalqesnumber2',
                  style: TextFontStyle.txtfontstyle14w600c637381,
                ),
              ],
            ),
            UIHelper.verticalSpace(8.h),
            progressbar2,
            UIHelper.verticalspace16,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  progressday3,
                  style: TextFontStyle.txtfontstyle14w600c637381,
                ),
                Text(
                  '$correctionqes3/$totalqesnumber3',
                  style: TextFontStyle.txtfontstyle14w600c637381,
                ),
              ],
            ),
            UIHelper.verticalSpace(8.h),
            progressbar3,
          ],
        ),
      ),
    );
  }
}
