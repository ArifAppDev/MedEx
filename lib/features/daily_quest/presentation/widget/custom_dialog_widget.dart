import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class CustomDialogWidget extends StatelessWidget {
  const CustomDialogWidget({
    super.key,
    required this.questionController,
    required this.cardiology,
    required this.neurology,

    required this.toogleswitch,
  });
  final TextEditingController questionController;
  final Widget cardiology;
  final Widget neurology;
  final Widget toogleswitch;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Generate Custom Quiz',
          style: TextFontStyle.txtfontstyle16w500c454F5BrobotoMono,
        ),
        UIHelper.verticalSpace(4.h),
        Text(
          'Create a personalized quiz from your question bank',
          style: TextFontStyle.txtfontstyle12w400c637381inter,
        ),
        UIHelper.verticalspace24,
        Text(
          'Number of Questions',
          style: TextFontStyle.txtfontstyle14w500c454F5BrobotoMono,
        ),

        UIHelper.verticalspace16,

        CustomTextField(
          controller: questionController,
          hintText: 'Enter',
          fillColor: AppColors.cFFFFFF,
          borderColor: AppColors.c919EAB,
          borderRadius: 12.r,
          inputAction: TextInputAction.done,
        ),

        UIHelper.verticalspace24,
        Text(
          'Select Topics',
          style: TextFontStyle.txtfontstyle14w500c454F5BrobotoMono,
        ),
        UIHelper.verticalspace12,

        Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(
            right: 12.w,
            left: 12.w,
            top: 12.h,
            bottom: 30.h,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.cF5F6F7,
          ),
          child: Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [cardiology, neurology],
          ),
        ),

        Row(
          children: [
            toogleswitch,

            Expanded(
              child: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                'Include incorrect answers only',
                style: TextFontStyle.txtfontstyle11w400c454F5BrobotoMono,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
