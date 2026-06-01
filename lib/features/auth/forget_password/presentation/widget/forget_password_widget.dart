import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/common_widgets/custom_button_primary.dart';
import 'package:med_ex/common_widgets/custom_text_field.dart';
import 'package:med_ex/constants/app_validator.dart';
import 'package:med_ex/constants/text_font_style.dart';
import 'package:med_ex/helpers/ui_helpers.dart';


class ForgetPasswordWidget extends StatelessWidget {
  const ForgetPasswordWidget({
    super.key,
    required this.emailConroller,
    required this.ontapSendCode,
  });
  final TextEditingController emailConroller;
  final VoidCallback ontapSendCode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIHelper.verticalspace24,
        Text(
          'Forgot your password?',
          style: TextFontStyle.txtfontstyle16w700c3D3B51,
        ),
        UIHelper.verticalSpace(4.h),

        Text(
          'Please enter the email address associated with your account.',
          style: TextFontStyle.txtfontstyle14w400c919EAB,
        ),
        UIHelper.verticalspace24,

        Text('Email', style: TextFontStyle.txtfontstyle16w500c3D3B51),
        UIHelper.verticalspace12,

        CustomTextField(
          controller: emailConroller,
          hintText: 'Enter your email',
          fillColor: AppColors.cFAFAFA,
          borderColor: AppColors.cDFE3E8,
          prefixIcon: AppIcons.mail,
          borderRadius: 8.r,
          inputAction: TextInputAction.done,
          validator: AppValidator.validateEmail,
        ),

        UIHelper.verticalspace32,
        CustomButtonprimary(
          title: 'Send Code',
          onTap: ontapSendCode,
          buttonColor: AppColors.primaryColor,
          textColor: AppColors.cF9FAFB,
          svgicon: AppIcons.send,
        ),
      ],
    );
  }
}
