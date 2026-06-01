import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomQuestPreferenceCard extends StatelessWidget {
  const CustomQuestPreferenceCard({
    super.key,
    required this.title,
    required this.questNumber,
    required this.subtitle,
    required this.selectUnselectIcon,
    required this.cardColor,
    required this.borderColor,
    required this.questContainerColor,
    required this.onTap,
  });

  final String title;
  final String questNumber;
  final String subtitle;
  final String selectUnselectIcon;
  final Color cardColor;
  final Color borderColor;
  final Color questContainerColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: cardColor,
            border: Border.all(color: borderColor, width: 1.w),
          ),
          padding: EdgeInsets.all(16.sp),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style:
                            TextFontStyle.txtfontstyle14w500c454F5BrobotoMono,
                      ),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.r),
                              color: questContainerColor,
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            child: Text(
                              questNumber,
                              style: TextFontStyle
                                  .txtfontstyle14w400c919EABatkinsonHyperlegible,
                            ),
                          ),
                          UIHelper.horizontalSpace(8.w),
                          Text(
                            subtitle,
                            style: TextFontStyle
                                .txtfontstyle12w400c919EABatkinsonHyperlegible,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              Row(
                children: [
                  SvgPicture.asset(
                    selectUnselectIcon,
                    height: 24.h,
                    width: 24.w,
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
