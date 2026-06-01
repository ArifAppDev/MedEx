import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomQuestionReviewCard extends StatelessWidget {
  const CustomQuestionReviewCard({
    super.key,
    required this.question,
    required this.catagory,
    required this.yourAnswer,
    required this.correctAnswer,
  });
  final String question;
  final String catagory;
  final String yourAnswer;
  final String correctAnswer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Container(
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.cF5F5F5,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(AppIcons.wrong),
                UIHelper.horizontalspace12,

                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          question,
                          style:
                              TextFontStyle.txtfontstyle12w400c454F5Brobtoflex,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      UIHelper.horizontalSpace(8.w),

                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.r),
                          color: AppColors.cFFFFFF,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Text(
                          catagory,
                          style: TextFontStyle.txtfontstyle10w400c454F5Binter,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(8.h),
            Padding(
              padding: EdgeInsets.only(left: 28.w),
              child: Row(
                children: [
                  Text(
                    'Your Answer: ',
                    style: TextFontStyle
                        .txtfontstyle13w400c637381atkinsonHyperlegible,
                  ),
                  Expanded(
                    child: Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      yourAnswer,
                      style: TextFontStyle
                          .txtfontstyle13w400c637381atkinsonHyperlegible
                          .copyWith(color: AppColors.cB52323),
                    ),
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Padding(
              padding: EdgeInsets.only(left: 28.w),
              child: Row(
                children: [
                  Text(
                    'Correct answer: ',
                    style: TextFontStyle
                        .txtfontstyle12w400c637381atkinsonHyperlegible,
                  ),

                  Expanded(
                    child: Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      correctAnswer,
                      style: TextFontStyle
                          .txtfontstyle12w400c637381atkinsonHyperlegible
                          .copyWith(color: AppColors.c229A16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
