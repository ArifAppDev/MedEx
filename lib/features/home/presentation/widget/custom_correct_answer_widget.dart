import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_select_unselect_container.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomCorrectAnswerWidget extends StatelessWidget {
  const CustomCorrectAnswerWidget({
    super.key,
    required this.question,
    required this.answer,
    required this.explanation,
    required this.totalScore,
    required this.point,
    required this.button,
    required this.options,
    required this.selectedIndex,
  });

  final String question;
  final String answer;
  final String explanation;
  final String totalScore;
  final String point;
  final Widget button;

  final List<String> options;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIHelper.verticalSpace(80.h),
        Center(child: SvgPicture.asset(AppIcons.doneans)),
        UIHelper.verticalspace12,
        Center(
          child: Text(
            'Correct Answer!',
            style: TextFontStyle.txtfontstyle18w700c229A16,
          ),
        ),
        UIHelper.verticalSpace(4.h),
        Center(
          child: Text(
            'Great job!',
            style: TextFontStyle.txtfontstyle14w400c637381inter,
          ),
        ),
        UIHelper.verticalSpace(18.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cFFFFFF,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x26A8A726),
                  blurRadius: 20,
                  spreadRadius: -1,
                  offset: const Offset(0, 0),
                  blurStyle: BlurStyle.outer,
                ),
              ],
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Question:',
                  style: TextFontStyle.txtfontstyle16w400c212B36robotomono,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8.h, bottom: 16.h),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cF6F6F6,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.all(12.sp),
                    child: Text(
                      question,
                      style: TextFontStyle
                          .txtfontstyle14w400c3D3B51atkinsonHyperlegible,
                    ),
                  ),
                ),
                if (options.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(options.length, (index) {
                          final optionText = options[index];
                          final isSelected = index == selectedIndex;
                          final isCorrect = optionText == answer;
                          Color containerColor = AppColors.cFFFFFF;
                          Color borderColor = AppColors.cE5E7EB;
                          String icon = AppIcons.circle;
                          if (isCorrect) {
                            containerColor = AppColors.cE6FDF2;
                            borderColor = AppColors.c0CAF60;
                            icon = AppIcons.circleSelect;
                          } else if (isSelected && !isCorrect) {
                            containerColor = AppColors.cFFFFFF;
                            borderColor = AppColors.primaryColor;
                            icon = AppIcons.circleSelect;
                          }
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: CustomSelectUnselectContainer(
                              title: optionText,
                              containerColor: containerColor,
                              borderColor: borderColor,
                              selectunselectIcon: icon,
                              iconColor: isCorrect
                                  ? AppColors.c0CAF60
                                  : AppColors.c637381,
                              onTap: () {},
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                Text(
                  'Your Answer',
                  style: TextFontStyle.txtfontstyle16w400c212B36robotomono,
                ),
                UIHelper.verticalSpace(8.h),
                Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.cF4F6F8,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  child: Text(
                    answer,
                    style: TextFontStyle.txtfontstyle16w400c229A16,
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
                  child: Text(
                    'Explanation',
                    style: TextFontStyle.txtfontstyle16w400c212B36robotomono,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8.h, bottom: 16.h),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cF6F6F6,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.all(12.sp),
                    child: Text(
                      explanation,
                      style: TextFontStyle
                          .txtfontstyle14w400c3D3B51atkinsonHyperlegible,
                    ),
                  ),
                ),

                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cE9FCD4,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 12.h,
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 60.h),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.cF9FAFB,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                spreadRadius: 0,
                                offset: const Offset(0, 0),
                                blurStyle: BlurStyle.outer,
                              ),
                            ],
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                          padding: EdgeInsets.all(8.sp),
                          child: SvgPicture.asset(AppIcons.reward),
                        ),
                      ),
                      UIHelper.horizontalspace12,
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Score: $totalScore',
                              style: TextFontStyle
                                  .txtfontstyle14w400c454F5BatkinsonHyperlegible,
                            ),
                            Text(
                              'You just scored $point points for answering correctly on your first attempt.\n\nThis question will be rescheduled in 2 months.',
                              style: TextFontStyle
                                  .txtfontstyle12w500c212B36robotoMono,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                UIHelper.verticalSpace(32.h),
                button,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
