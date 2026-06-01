import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomQuestionReviewWidget extends StatelessWidget {
  const CustomQuestionReviewWidget({
    super.key,
    required this.searchquestionController,
    required this.listgenerate,
    required this.generateQuiz,

    required this.dropdownText,
    required this.dropdownwidget,
  });
  final TextEditingController searchquestionController;
  final Widget listgenerate;
  final VoidCallback generateQuiz;
  final Widget dropdownwidget;
  final String dropdownText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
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
        padding: EdgeInsets.all(12.sp),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalspace12,

            Row(
              children: [
                Expanded(
                  child: Text(
                    'Question Review',
                    style: TextFontStyle.txtfontstyle16w500c454F5BrobotoMono,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                GestureDetector(
                  onTap: generateQuiz,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(AppIcons.plus),
                      UIHelper.horizontalSpace(6.w),
                      Text(
                        'Generate Quiz',
                        style: TextFontStyle
                            .txtfontstyle12w500primaryColorrobotoMono,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            UIHelper.verticalspace16,
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: searchquestionController,
                    hintText: 'Search questions...',
                    prefixIcon: AppIcons.search,
                    fillColor: AppColors.cFFFFFF,
                    borderColor: AppColors.cF4F6F8,
                    borderRadius: 10.r,
                    inputAction: TextInputAction.done,
                  ),
                ),

                UIHelper.horizontalspace12,

                dropdownwidget,
              ],
            ),
            UIHelper.verticalspace16,
            listgenerate,
          ],
        ),
      ),
    );
  }
}
