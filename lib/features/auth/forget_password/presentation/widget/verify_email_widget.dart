import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/pinput_field.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class VerifyEmailWidget extends StatelessWidget {
  const VerifyEmailWidget({
    super.key,
    required this.verifyemailController,
    required this.onTapVerify,
    required this.onTapResendCode,
  });
  final TextEditingController verifyemailController;
  final VoidCallback onTapVerify;
  final VoidCallback onTapResendCode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIHelper.verticalspace24,
        Text(
          'Please check your email?',
          style: TextFontStyle.txtfontstyle16w700c3D3B51,
        ),
        UIHelper.verticalSpace(4.h),
        Text(
          "We've emailed a 6-digit confirmation code, please enter the codein below box to verify your email.",
          style: TextFontStyle.txtfontstyle14w400c919EAB,
        ),
        UIHelper.verticalspace24,

        Center(child: PinputField(controller: verifyemailController)),

        UIHelper.verticalspace32,

        CustomButtonprimary(
          title: 'Verify',
          onTap: onTapVerify,
          buttonColor: AppColors.primaryColor,
          textColor: AppColors.cF9FAFB,
        ),
        UIHelper.verticalspace12,

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Didn’t get a code?',
              style: TextFontStyle.txtfontstyle14w400c919EABrobotomono,
            ),
            UIHelper.horizontalSpace(8.w),
            GestureDetector(
              onTap: onTapResendCode,
              child: Text(
                'Resend Code',
                style: TextFontStyle.txtfontstyle14w400primaryColorrobotomono,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
