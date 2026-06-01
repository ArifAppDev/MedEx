import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/assets_helper/app_image.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';

class InformedConstendWidget extends StatelessWidget {
  const InformedConstendWidget({
    super.key,
    required this.sizedBox,
    required this.onTapContinue,
  });
  final Widget sizedBox;
  final VoidCallback onTapContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UIHelper.verticalspace16,
        Padding(
          padding: EdgeInsets.only(
            right: 110.w,
            left: 110.w,
            top: 60.h,
            bottom: 60.h,
          ),
          child: Image.asset(AppImages.gamurs),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cFFFFFF,
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informed Consent',
                style: TextFontStyle.txtfontstyle14w700c3D3B51,
              ),
              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Study Title: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'MedQuest - A Spaced Repetition Learning Platform for Medical Residents ',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),

              UIHelper.verticalspace16,
              RichText(
                text: TextSpan(
                  text: 'Purpose of the Study: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'This research study aims to evaluate the effectiveness of spaced repetition learning techniques in improving medical knowledge retention among residents.',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),

              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Procedures: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'Procedures: If you agree to participate, you will be asked to:',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(10.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Container(
                      padding: EdgeInsets.all(3.w),

                      decoration: BoxDecoration(
                        color: AppColors.c637381,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Complete daily or weekly question sets (quests) on medical topics',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(8.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Container(
                      padding: EdgeInsets.all(3.w),

                      decoration: BoxDecoration(
                        color: AppColors.c637381,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Review explanations and educational content',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(8.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Container(
                      padding: EdgeInsets.all(3.w),

                      decoration: BoxDecoration(
                        color: AppColors.c637381,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Track your progress and performance over time',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(8.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Container(
                      padding: EdgeInsets.all(3.w),

                      decoration: BoxDecoration(
                        color: AppColors.c637381,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Participate in scheduled review sessions based on spaced repetition algorithms',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ],
              ),

              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Duration: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'Your participation in this study will last for the duration of your residency training or until you choose to withdraw.',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),

              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Risks and Benefits: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'There are minimal risks associated with this study. The primary risk is the time commitment required to complete quests. Benefits include improved medical knowledge retention and better exam preparation.',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),

              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Confidentiality: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'All data collected will be kept confidential. Your performance data will be anonymized for research purposes. Only aggregate data will be shared in publications or presentations.',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),

              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Voluntary Participation: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'Your participation is completely voluntary. You may withdraw at any time without penalty. Your decision to participate or not will not affect your residency training.',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),

              UIHelper.verticalspace16,

              RichText(
                text: TextSpan(
                  text: 'Questions or Concerns: ',
                  style: TextFontStyle.txtfontstyle12w400c3D3B51,

                  children: <TextSpan>[
                    TextSpan(
                      text:
                          'If you have any questions about this study, please contact:',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ],
                ),
              ),
              UIHelper.verticalspace16,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: AppColors.c637381,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Hanna Jia',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ],
              ),
              UIHelper.verticalspace16,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Container(
                      padding: EdgeInsets.all(3.w),

                      decoration: BoxDecoration(
                        color: AppColors.c637381,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Email: hanna.jia@som.umaryland.edu',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ],
              ),
              UIHelper.verticalspace16,
              Text(
                'By checking the box below, you acknowledge that you have read and understood this consent form and agree to participate in this research study.',
                style: TextFontStyle.txtfontstyle12w400c637381,
              ),
            ],
          ),
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBox,

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Text(
                      'I agree to participate in this research study and consent to the collection and use of my data as described above.',
                      style: TextFontStyle.txtfontstyle12w400c637381,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: 40.h, bottom: 32.h),
              child: CustomButtonprimary(
                title: 'Continue',
                onTap: onTapContinue,
                buttonColor: AppColors.primaryColor,
                textColor: AppColors.cF9FAFB,
                svgicon: AppIcons.arrowright,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
